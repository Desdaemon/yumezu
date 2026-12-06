"""Cuts egui_material_icons' filled font down to the icons the app names.

Usage: python3 tools/icon_subset.py
Writes assets/material-icons.ttf and assets/material-icons.txt, one icon name per line.
Rerun after naming a new `ICON_*`; `src/ui/icons.rs` tests that the list covers every name.
"""

import json
import re
import subprocess
from pathlib import Path

from fontTools import subset

ROOT = Path(__file__).resolve().parent.parent
FONT = "MaterialSymbolsRounded_Filled-Regular.ttf"
ICON_NAME = re.compile(r"\bICON_[A-Z0-9_]+\b")
ICON_CONST = re.compile(r'pub const (ICON_[A-Z0-9_]+): crate::MaterialIcon = crate::MaterialIcon::new\("\\u\{([0-9a-f]+)\}"\);')


def crate_dir(name: str) -> Path:
    metadata = json.loads(
        subprocess.check_output(["cargo", "metadata", "--format-version", "1"], cwd=ROOT)
    )
    manifest = next(p["manifest_path"] for p in metadata["packages"] if p["name"] == name)
    return Path(manifest).parent


def named_icons() -> list[str]:
    sources = [*ROOT.glob("src/**/*.rs"), *ROOT.glob("crates/**/*.rs")]
    return sorted({name for source in sources for name in ICON_NAME.findall(source.read_text())})


def main() -> None:
    crate = crate_dir("egui_material_icons")
    codepoints = dict(ICON_CONST.findall((crate / "src/icons.rs").read_text()))
    names = named_icons()
    unknown = [name for name in names if name not in codepoints]
    if unknown:
        raise SystemExit(f"not in egui_material_icons: {', '.join(unknown)}")

    options = subset.Options()
    # Icons are drawn by codepoint; the ligatures that spell them by name are dead weight.
    options.layout_features = []
    options.drop_tables += ["GSUB", "STAT"]
    options.hinting = False
    font = subset.load_font(str(crate / FONT), options)
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=[int(codepoints[name], 16) for name in names])
    subsetter.subset(font)
    subset.save_font(font, str(ROOT / "assets/material-icons.ttf"), options)

    (ROOT / "assets/material-icons.txt").write_text("".join(f"{name}\n" for name in names))
    print(f"{len(names)} icons, {(ROOT / 'assets/material-icons.ttf').stat().st_size} bytes")


if __name__ == "__main__":
    main()
