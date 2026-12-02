set dotenv-load

# Serves the page beside dreamweaver on production's data, in zellij as `.zellij.kdl` lays out; `args` go to trunk.
serve *args: prod-data
    #!/usr/bin/env bash
    set -euo pipefail
    # A live session is reattached as it is; an exited one is dropped and opened afresh.
    zellij delete-session yumezu >/dev/null 2>&1 || true
    zellij attach yumezu 2>/dev/null \
        || YUMEZU_SERVE_ARGS='{{args}}' zellij --session yumezu --new-session-with-layout .zellij.kdl

# Downloads production's dump and thumbnail atlas into `target/prod`, each only when it changed.
prod-data:
    #!/usr/bin/env bash
    set -euo pipefail
    mkdir -p target/prod/atlas
    for file in data.json atlas/thumbnails.jpg atlas/unknown_location.png; do
        case $file in
            data.json) url=https://explorer.yumemiru.dev/data ;;
            *) url=https://explorer.yumemiru.dev/static/${file#atlas/} ;;
        esac
        newer=()
        [[ -f target/prod/$file ]] && newer=(--time-cond "target/prod/$file")
        curl -fsSR "${newer[@]}" -o "target/prod/$file" "$url"
    done

dist *args:
    trunk build --cargo-profile=min {{args}}

# Has Cloudflare drop its copy of the thumbnail atlas, to show a new pack before the cache expires.
purge-thumbnails:
    curl -fsS -X POST "https://api.cloudflare.com/client/v4/zones/$CF_ZONE/purge_cache" \
        -H "Authorization: Bearer $CF_KEY" -H "Content-Type: application/json" \
        --data '{"files":["https://explorer.yumemiru.dev/static/thumbnails.jpg"]}'

# Builds a signed apk at `target/android/yumezu.apk`; `just apk --features profile` for a profile build.
apk *args:
    android/build.sh {{args}}

# Installs the apk over adb; takes the same arguments as `apk`.
install *args: (apk args)
    adb install -r target/android/yumezu.apk

# Serves `data.json` and the thumbnail atlas, building both from the wiki and keeping them current.
dreamweaver:
    cargo run --release -p dreamweaver -- --data data.json

# Builds the server for Ubuntu 24.04; the host needs `ca-certificates` or it panics at startup.
dreamweaver-release:
    RUSTFLAGS="-C target-cpu=x86-64" cross build --release --locked -p dreamweaver --target x86_64-unknown-linux-gnu
    strip target/x86_64-unknown-linux-gnu/release/dreamweaver
    @ls -lh target/x86_64-unknown-linux-gnu/release/dreamweaver

test: && test-wasm test-browser test-arm
    cargo nextest run --workspace

# Runs the force-graph behaviour tests on wasm with SIMD on.
test-wasm:
    cargo test -p force_graph_3d --lib --target wasm32-wasip2

# Runs the app's tests in a browser, headless if chromedriver exists; `NO_HEADLESS=1` serves them.
test-browser:
    #!/usr/bin/env bash
    set -euo pipefail
    if [ -z "${NO_HEADLESS:-}" ] && command -v chromedriver >/dev/null; then
        cargo test -p yumezu --lib --target wasm32-unknown-unknown
    else
        NO_HEADLESS=1 cargo test -p yumezu --lib --target wasm32-unknown-unknown
    fi

# Runs the force-graph behaviour tests on armv8 under qemu.
test-arm:
    cross test -p force_graph_3d --lib --target aarch64-unknown-linux-gnu

# Times the kernel's variants here and on an adb phone. Args: `<nodes> <theta> <steps>`.
bench *args:
    tools/bench.sh {{args}}

# NO_STRIP: linuxdeploy's strip cannot read `.relr.dyn` and fails fatally.
# Unsigned without CARGO_PACKAGER_SIGN_PRIVATE_KEY; no update controls without YUMEZU_UPDATE_PUBKEY.
# Builds this host's desktop package into `target/packages`.
package:
    #!/usr/bin/env bash
    set -euo pipefail
    case "$(uname -s)" in
        Linux) formats=appimage ;;
        Darwin) formats=app,dmg ;;
        *) formats=nsis ;;
    esac
    cargo build --release --locked --bin yumezu_main
    NO_STRIP=1 APPIMAGE_EXTRACT_AND_RUN=1 cargo packager --release --formats "$formats"
