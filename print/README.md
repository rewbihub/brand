# Print — logo files for press

Process-CMYK vector logo files for print production and graphic-designer handoff.

## Contents

```
print/
├── logo.pdf                 (default treatment)
├── logo-all-white.pdf
├── logo-all-black.pdf
├── logo-inverse.pdf
├── logo-on-burgundy.pdf
├── logo-on-gold.pdf
├── spec-sheet.html          ← printable spec sheet (open, then Save as PDF)
├── proof-sheet.html         ← visual proof of all six files
└── README.md
```

Each PDF is **3 pages**:

| Page | Artwork | Page size |
|---|---|---|
| 1 | Horizontal lockup | 7.00 × 2.79 in |
| 2 | Vertical lockup | 5.50 × 3.97 in |
| 3 | Mark only | 3.66 × 4.00 in |

Pages are cropped tight to the artwork with the required clear space built in as padding.

## Which file to use

| File | Use on |
|---|---|
| `logo.pdf` | White and light backgrounds |
| `logo-all-white.pdf` | Dark, burgundy, gold, or photographic backgrounds (knockout) |
| `logo-all-black.pdf` | Single-color print, engraving, stamping |
| `logo-inverse.pdf` | Busy light backgrounds; keeps a dark wordmark |
| `logo-on-burgundy.pdf` | Backgrounds at or near `#610D2E` |
| `logo-on-gold.pdf` | Backgrounds in the gold range |

For screen and web use, take the vectors from [`/logos`](../logos) and [`/icons`](../icons) instead.

## Color

These are process CMYK: color is written directly as `DeviceCMYK` ink values, no RGB
objects or ICC profiles remain, and gradients are true CMYK axial shadings.

Black and white are exact — solid black is **100% K only**, white is **zero ink** — so
single-ink and knockout jobs are already correct.

**Ink values come from the REWBI Signature Colors sheet** — the brand's own press
specifications, not a generic conversion. The files carry no embedded output intent,
so they are not PDF/X — add one at the press if the job requires it.

| Name | HEX | CMYK in file |
|---|---|---|
| Dark Wine | `#610D2E` | 40 / 98 / 60 / 50 |
| Warm Sand | `#F4C688` | 3 / 23 / 52 / 0 |
| Antique Bronze | `#986822` | 33 / 56 / 100 / 18 |
| Black | `#000000` | 0 / 0 / 0 / 100 |
| White | `#FFFFFF` | 0 / 0 / 0 / 0 |

Three colors sit outside the signature sheet and are used only by the **inverse**
treatment: `#C69755` (0 / 24 / 58 / 22), `#9A3454` (0 / 66 / 45 / 40), and its
off-white background `#FAF6EF` (0 / 2 / 4 / 2). These were converted arithmetically —
soft-proof them if you run that treatment.

**On black:** the signature sheet lists a rich black of 75 / 68 / 67 / 90 for large
solid fields. These files use **100% K only**, because the black here is logo linework
and fine detail, where a four-color black invites registration and trapping problems —
and because the all-black treatment exists precisely for single-ink jobs. Ask if you
need a rich-black version for a large solid application.

**Gold is a gradient,** not a flat tone — Warm Sand at the top falling to Antique
Bronze at the base (vertical), interpolated in CMYK between the two published builds.
Hold the gradient wherever the process allows; use a flat stop only where a gradient
cannot render (single-color print, small-scale foil, embroidery, tiny applications).

## Technical

- Vector paths only — **no embedded fonts** (all type outlined), **no raster images**
- `DeviceCMYK` throughout; live CMYK axial gradients
- No embedded output intent (not PDF/X)
- **Metadata stripped** — no producer, creator, dates, XMP, or document ID
- No auto-zoom or forced page layout; opens at natural size
- No crop marks or bleed (loose logo files, not trimmed pieces)
- Opaque filled background rectangles; no transparency

## Notes for the press

- Minimum print size: **0.5 in** wide for the horizontal lockup. Below that, use the mark alone.
- Clear space on all sides equals the height of the mark's shortest tower.
- One-ink jobs: `logo-all-black.pdf` at 100% K, or `logo-all-white.pdf` as a knockout.
- Foil, letterpress, deboss, engraving: start from the all-black or all-white file.
- Do not recolor, stretch, rotate, re-trace, or rebuild the lockup.

## Source

Generated from the master outlined artwork in [`/logos`](../logos) and `/src/variants/`.
Pantone spot matches, crop marks and bleed, other scales, or EPS/AI versions can be
produced from the same master paths on request.
