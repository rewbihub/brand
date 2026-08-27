# Real Estate & Wealth Building Institute — Brand Assets

Logos, the product mark, color, type, and usage rules for the **Real Estate & Wealth Building Institute** (REWBI). Everything a partner, designer, or vendor needs to represent the brand correctly — without digging through the repo.

> **Quick rules:** Always write the name as **Real Estate & Wealth Building Institute** or **REWBI**. Keep clear space around the mark, never recolor it, and never stretch or rotate it. Full rules are in [Usage](#usage).

For a visual one-page overview, open [`Brand Guidelines.html`](/Brand%20Guidelines.html).

---

## Logo

The primary lockup pairs the skyline mark with the wordmark. Use the **horizontal** lockup by default; use the **vertical** lockup where width is tight (avatars, posters, signage).

| Version | Preview |
|---|---|
| Horizontal (default) | ![Horizontal](/logos/logo-horizontal.svg) |
| Vertical | ![Vertical](/logos/logo-vertical.svg) |

**Color treatments** — each lockup ships in five treatments under `logos/<treatment>/`:

| Treatment | Use it on |
|---|---|
| Default | Light / white backgrounds |
| `all-white` | Dark, burgundy, gold, or photographic backgrounds (knockout) |
| `all-black` | Single-color print, engraving, fax |
| `inverse` | A brighter, higher-contrast cut for busy light backgrounds (keeps a dark wordmark) |
| `on-burgundy` | Backgrounds at or near `#610D2E` |
| `on-gold` | Backgrounds in the gold range |

[Browse all logo files →](/logos)

---

## Product Mark

The skyline monogram, used on its own where the full name already appears or space is tight — app icons, favicons, social avatars, watermarks.

| Version | Preview |
|---|---|
| Mark (svg) | ![Mark](/icons/icon.svg) |
| Inverse (svg) | ![Inverse mark](/icons/icon-inverse.svg) |
| 256px (png) | ![256](/icons/256x256.png "Product mark 256px") |
| 128px (png) | ![128](/icons/128x128.png "Product mark 128px") |
| 64px (png) | ![64](/icons/64x64.png "Product mark 64px") |
| 32px (png) | ![32](/icons/32x32.png "Product mark 32px") |
| 16px (png) | ![16](/icons/16x16.png "Product mark 16px") |

PNGs are available at 16, 32, 48, 64, 128, 256, 512, 1024, and 2048px, plus `favicon.ico`.
[View all sizes →](/icons)

---

## App Icon Build Variants

Ready-to-ship app-icon sets for iOS and Android, one per release channel, so testers can tell builds apart on the home screen. The mark sits on burgundy — gold gradient towers with a white skyline.

| Channel | Badge |
|---|---|
| `prod` | none |
| `beta` | gold pill, burgundy label |
| `dev`  | gold pill, burgundy label |

- `build_variants/iOS/AppIcon-<channel>.appiconset/` — drops straight into Xcode `Assets.xcassets`.
- `build_variants/Android/<channel>/` — editable layers (`foreground.svg`, `background.svg`, `monochrome.svg`) plus a ready-to-copy adaptive `res/` tree (mdpi → xxxhdpi).

Everything here is **generated** from `src/variants/on-burgundy/icon.svg` (mark) and `src/variants/all-white/icon.svg` (monochrome). To rebuild, run `./scripts/icongen.sh app-icons`.

[Browse the sets →](/build_variants)

---

## Identity & Social

| Asset | Preview |
|---|---|
| Horizontal identity render | ![Identity horizontal](/media-assets/identity-horizontal.png) |
| Vertical identity render | ![Identity vertical](/media-assets/identity-vertical.png) |

Ready-sized profile and share images live in [`/social`](/social) (Facebook, Instagram, LinkedIn / X / TikTok, YouTube, and an Open Graph card). Large press renders are in [`/media-assets`](/media-assets).

---

## Colors

The palette is intentionally tight: **burgundy** carries the brand, **gold** elevates it, and a near-black / white pair handles type and surfaces.

| Name | Swatch | HEX | Role |
|---|---|---|---|
| Burgundy | ![#610D2E](https://www.singlecolorimage.com/get/610D2E/40x40) | `#610D2E` | Primary — wordmark, key shapes |
| Gold (light) | ![#F4C688](https://www.singlecolorimage.com/get/F4C688/40x40) | `#F4C688` | Top stop of the gold gradient |
| Gold (deep) | ![#986822](https://www.singlecolorimage.com/get/986822/40x40) | `#986822` | Bottom stop of the gold gradient |
| Ink | ![#1A1410](https://www.singlecolorimage.com/get/1A1410/40x40) | `#1A1410` | Body text, fine detail |
| Off White | ![#FAF6EF](https://www.singlecolorimage.com/get/FAF6EF/40x40) | `#FAF6EF` | Warm background |
| True White | ![#FFFFFF](https://www.singlecolorimage.com/get/FFFFFF/40x40) | `#FFFFFF` | Surfaces, knockout |

**Gold is a gradient,** not a flat tone — `#F4C688` at the top falling to `#986822` at the base (vertical). Use the flat stops only when a gradient can't render (single-color print, tiny UI).

```
Burgundy   #610D2E
Gold ↑     #F4C688   (light stop)
Gold ↓     #986822   (deep stop)
Ink        #1A1410
Off White  #FAF6EF
White      #FFFFFF
```

---

## Type

| Use | Typeface | Notes |
|---|---|---|
| Logotype | Engraved Roman serif (Trajan-style caps) | Part of the artwork — do not re-typeset the name |
| Headlines | [Cinzel](https://fonts.google.com/specimen/Cinzel) | Open-source match to the logotype; all-caps display |
| Body & UI | [EB Garamond](https://fonts.google.com/specimen/EB+Garamond) | Long-form copy, captions, and labels |

Set headlines in Cinzel to echo the wordmark; keep running text in EB Garamond. Reserve all-caps for short display lines only.

---

## Usage

**Do**
- Keep clear space around the logo equal to the height of the mark's shortest tower.
- Place the logo on backgrounds that give it room and contrast; switch to the matching treatment (`inverse`, `all-white`, `on-burgundy`, `on-gold`) as the background demands.
- Honor the minimum size: ~`24px` tall for the mark on screen, ~`0.5in` for the horizontal lockup in print.

**Don't**
- Recolor, add effects to, or flatten the gold gradient into an off-brand tone.
- Stretch, condense, rotate, or rebuild the lockup, or re-type the name in another font.
- Crowd the logo, place it on low-contrast backgrounds, or box it in unnecessarily.

**Naming**
- Full name: **Real Estate & Wealth Building Institute**. Short form: **REWBI**.
- Use the ampersand (**&**), not the word "and," in the name.

---

## Trademark

"Real Estate & Wealth Building Institute" and the REWBI skyline mark are trademarks of the Real Estate & Wealth Building Institute. Do not use them to imply endorsement or partnership without written permission.

---

## Repository (for maintainers)

The three files in `src/` are the single source of truth — the only files edited by hand:

- `src/icon.svg` — the skyline mark (non-square, transparent).
- `src/logo-horizontal.svg` — wide lockup.
- `src/logo-vertical.svg` — tall lockup.

Each treatment keeps its own copies under `src/variants/<name>/` (`all-black`, `all-white`, `inverse`, `on-burgundy`, `on-gold`). Everything under `icons/`, `logos/`, and `media-assets/` is **generated** — don't hand-edit it.

```
src/            source-of-truth SVGs (edit these)
src/variants/   recolored sources per treatment
icons/          favicon + square PNGs (16…2048) + svg marks
logos/          horizontal & vertical lockups, all treatments
media-assets/   large identity renders for decks / press
social/         pre-sized profile & share images
build_variants/ per-channel (prod/beta/dev) iOS + Android app-icon sets
scripts/        the generator (icongen.sh) + helpers
```

To rebuild after editing a source SVG: install `rsvg-convert` and ImageMagick (`optipng` optional; `perl` is also needed for `app-icons`), then run `./scripts/icongen.sh` — or a single target: `icons`, `favicon`, `logos`, `media`, `variants`, or `app-icons`. Run `./scripts/icongen.sh --help` for usage.
