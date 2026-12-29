# Cigarillo case

![Cigarillo case](preview.png)

Pocket cases for **five Don Collins Quilambo cigarillos** — designed for them, because no cigarillo
holder we could find fit. Sized from calipered Quilambos: **11.6 × 105 mm** (five side by side measure
58 mm, so the "10 mm" on the box was nominal). Anything that size fits; change `cig_d` / `cig_l` for
other stock. Two versions:

- **Humidor** — hinged flip-top that carries a **2-way humidity pack** (HumiSmart / Boveda) in the lid
  behind a snap-in vented grille, sealed with a TPU gasket and held shut by a front clasp.
- **Slide case** — flat box with a dovetail sliding lid. No pack; for a night out.

## Parts

| Part | File | Size | Print |
|---|---|---|---|
| **Humidor base** | `humidor_base.scad` | 117.2 × 84.0 × 20.5 mm | PETG, upright, no supports |
| **Humidor lid** | `humidor_lid.scad` | 117.2 × 85.6 × 24.1 mm | PETG, **upside down** (as emitted), no supports |
| **Humidor grille** | `humidor_grille.scad` | 107.6 × 64.7 × 1.2 mm | PETG, flat |
| **Humidor gasket** | `humidor_gasket.scad` | 114.8 × 72.6 × 1.35 mm | **TPU 95A**, flat |
| **Slide case base** | `slide_case_base.scad` | 116.0 × 73.8 × 16.8 mm | PETG, upright, no supports |
| **Slide case lid** | `slide_case_lid.scad` | 112.8 × 70.2 × 2.0 mm | PETG, wide face down |

Assembled humidor: about 117 × 75 × 22 mm.

## Hardware (humidor)

| Item | Qty | Notes |
|---|---|---|
| M3 × 12 socket or pan head screw | 2 | the hinge pins, one per end — metal, not nylon |
| M3 × 5 heat-set insert (⌀4.2, hole 4.0) | 2 | in the ends of the base's middle knuckle |
| 2-way humidity pack | 1 | pocket fits **61 × 103 × 3.25** (HumiSmart); Boveda Size 8 needs `pack_w=64`, `pack_l=70` |

Press the inserts in **before** fitting the lid (230–245 °C for PETG, flush or just below the knuckle
face — there's only 0.4 mm to the lid knuckle). Then drive a screw in from each end.

No inserts? `base_hole = "tap"` sizes the hole to self-tap M3 × 16 into the PETG instead. It works,
but the plastic threads wear.

## How the humidor goes together

- **Pack** sits in a 63 × 105 × 4 mm pocket in the lid.
- **Grille** presses into the lid rim under it, slots facing the cigarillos. Six ledges on the rim catch
  it; a notch at the front centre lets a fingernail pop it out to swap packs.
- **Gasket** sits in a 1.4 × 1.2 mm groove on top of the base walls and stands **0.15 mm** proud.
- **Clasp** — a flexible tab down the front that hooks under the base's bottom edge, with 1.0 mm of
  reach past it. It's what holds the lid shut; two click bumps on the rim only centre it. Pull the
  bottom of the tab outward to open.

## Why it's built this way

**The gasket only stands 0.15 proud.** 95A TPU barely compresses. At 0.4 it held the lid up hard
enough that the clasp couldn't reach the base edge. A pack only holds humidity in a near-sealed box,
so the gasket matters — but it has to lose to the clasp.

**The clasp reaches 1.0 mm past the base, not 0.15.** The first lid was modelled with 0.15 and never
caught: first-layer squish and layer rounding ate it. The trade is that the lid can lift slightly before
the hook catches; the gasket takes up most of that.

**The click bumps sit 0.2 above the dimple centre.** Below it, the dimple's lower slope pushes the lid
*up*. `detent_drop` is negative on purpose — and the dimples in the base are fixed by `base_detent`,
so lid changes never move them.

**The case is 75 mm wide because of the cigarillos, not the pack.** Five 12.6 mm cradles plus four
dividers is 67.8 mm inside; the 63 mm pack pocket fits within that.

## `check_fit.py`

Renders the parts in their assembled positions and measures every overlap that matters:

```sh
python3 cigarillo-case/check_fit.py
```

| Check | Passes when |
|---|---|
| closed | lid on base touches only at the flat seam |
| swing 10–150° | lid clears the base all the way open |
| grille | only its four press-fit nubs overlap the lid rim |
| cigarillos | grille and lid clear five cigarillos in their cradles |

A clean mesh says nothing about how two parts meet, and every fit bug this model had was one of these.

## Recommended print settings

| Setting | PETG parts | TPU gasket |
|---|---|---|
| Layer height | 0.2 mm | 0.2 mm |
| Walls | 3 | 3+ (the ring is all wall) |
| Infill | 15% | 100% |
| Speed | normal; slow the clasp tab's outer walls | **25–40 mm/s** — not a high-speed profile |
| Supports | **None** | None |

For the gasket: short slow retraction (0.5–1 mm) or none, and put the seam in a corner — a blob on the
sealing face is a leak path.

## Parameters

Each part file `include`s `humidor_common.scad` or `slide_case_common.scad`; set these there or with `-D`.

| Parameter | Default | |
|---|---|---|
| `count` | 5 | cigarillos |
| `cig_d`, `cig_l` | 11.6, 105 | calipered stock |
| `pack_w`, `pack_l`, `pack_t` | 61, 103, 3.25 | humidity pack; the file refuses to build if it won't fit |
| `gasket_proud` | 0.15 | raise to 0.25 if it doesn't seal, lower if the clasp won't catch |
| `hook_slack` | 1.0 | clasp reach past the base's bottom edge |
| `grille_fit`, `nub` | 0.15, 0.35 | grille looseness / press-fit grip |
| `base_hole` | `"insert"` | or `"tap"` |
| `fit` (slide case) | 0.25 | lid-to-groove clearance per side |
