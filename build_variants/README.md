# build_variants

REWBI app-icon sets for iOS and Android, one per release channel.

## Channels

| Channel | Badge |
|---|---|
| `prod` | none |
| `beta` | Warm Sand pill, burgundy label |
| `dev`  | Warm Sand pill, burgundy label |

Badges let testers tell builds apart on the home screen. The mark is the REWBI
icon on burgundy: gold gradient with a white skyline.

## What's in here

- `iOS/AppIcon-<channel>.appiconset/` drops into Xcode `Assets.xcassets`.
- `Android/<channel>/` holds the editable layers (`foreground.svg`,
  `background.svg`, `monochrome.svg`) and a ready-to-copy `res/` tree.

To restyle, edit the source mark or the layer SVGs, then regenerate:

    scripts/icongen.sh app-icons        # or a full rebuild: scripts/icongen.sh all

Source marks: `src/variants/on-burgundy/icon.svg` (mark) and
`src/variants/all-white/icon.svg` (monochrome). Needs `rsvg-convert`,
ImageMagick, and `perl`.
