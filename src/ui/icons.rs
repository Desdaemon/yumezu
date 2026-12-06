//! Material Symbols, cut down to the icons the app names; `tools/icon_subset.py` writes the cut.

use egui::epaint::text::{FontInsert, FontPriority, InsertFontFamily};

const CUT_FONT: &[u8] = include_bytes!("../../assets/material-icons.ttf");

/// Registers the cut font the way `egui_material_icons::initialize` registers the whole one.
pub(super) fn install_icon_font(ctx: &egui::Context) {
    let mut data = egui::FontData::from_static(CUT_FONT);
    data.tweak.y_offset_factor = 0.05;
    ctx.add_font(FontInsert::new(
        egui_material_icons::FONT_FAMILY,
        data,
        vec![
            InsertFontFamily {
                family: egui::FontFamily::Proportional,
                priority: FontPriority::Lowest,
            },
            InsertFontFamily {
                family: egui::FontFamily::Name(egui_material_icons::FONT_FAMILY.into()),
                priority: FontPriority::Highest,
            },
        ],
    ));
}

#[cfg(all(test, not(target_family = "wasm")))]
mod tests {
    use std::collections::BTreeSet;
    use std::path::Path;

    const CUT_NAMES: &str = include_str!("../../assets/material-icons.txt");

    fn named_icons(dir: &Path, names: &mut BTreeSet<String>) {
        for entry in std::fs::read_dir(dir).expect("an unreadable source folder") {
            let path = entry.expect("an unreadable source entry").path();
            if path.is_dir() {
                named_icons(&path, names);
                continue;
            }
            if path.extension().is_none_or(|extension| extension != "rs") {
                continue;
            }
            let source = std::fs::read_to_string(&path).expect("an unreadable source file");
            names.extend(icon_names(&source).map(str::to_owned));
        }
    }

    /// Matches `tools/icon_subset.py`'s `\bICON_[A-Z0-9_]+\b`.
    fn icon_names(source: &str) -> impl Iterator<Item = &str> {
        let identifier = |c: char| c.is_ascii_alphanumeric() || c == '_';
        source.match_indices("ICON_").filter_map(move |(start, _)| {
            if source[..start].ends_with(identifier) {
                return None;
            }
            let rest = &source[start..];
            let end = rest
                .find(|c: char| !(c.is_ascii_uppercase() || c.is_ascii_digit() || c == '_'))
                .unwrap_or(rest.len());
            let name = &rest[..end];
            let bounded = !rest[end..].starts_with(identifier);
            (bounded && name.len() > "ICON_".len()).then_some(name)
        })
    }

    #[test]
    fn the_cut_font_holds_every_icon_the_app_names() {
        let root = Path::new(env!("CARGO_MANIFEST_DIR"));
        let mut named = BTreeSet::new();
        named_icons(&root.join("src"), &mut named);
        named_icons(&root.join("crates"), &mut named);
        let cut: BTreeSet<String> = CUT_NAMES.lines().map(str::to_owned).collect();
        let missing: Vec<_> = named.difference(&cut).collect();
        assert!(missing.is_empty(), "run tools/icon_subset.py; missing {missing:?}");
    }
}
