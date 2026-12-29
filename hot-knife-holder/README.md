# Hot knife holder

![Hot knife holder](preview.png)

A **goblet for a capped Puffco Hot Knife**, after a glass carb-cap stand that happened to fit one. The double holds two on a shared foot; the single is one cup, for printing one per tool.

## Parts

| Part | File | Size | Print |
|---|---|---|---|
| **Double** | `holder_double.scad` | 110 × 60 × 73.4 mm | foot down, no supports |
| **Single** | `holder_single.scad` | 60 × 60 × 73.4 mm | foot down, no supports — **print one first** |

The single uses the same cup as the double for about half the plastic, so it doubles as the fit check.

## A loose cup, not a socket

The bore is **⌀20 × 55 deep**. The knife sizes behind it are **reported, not calipered** — about 131 × 11 mm for the newer version, 130 × 13 for the original — so nothing here depends on them being exact. 20 mm clears a 13 mm square body corner to corner (18.4), and either version drops in.

Loose means it leans. An 11 mm knife tilts about 9° at most, and the double's 50 mm spacing leaves about 6 mm between two caps leaning straight at each other.

**Capped, cap up.** Nothing hot goes in the cup.

## Other tools

Change `BORE` and `DEPTH` in `hot_knife_holder_common.scad`. Deeper is what makes a loose tool stand straighter. The asserts there are about the knives — change `KNIFE_L`, `KNIFE_THIN` and `KNIFE_WIDE` to match your tool.

## Recommended print settings

| Setting | Value |
|---|---|
| Material | PETG or PLA |
| Layer height | 0.2 mm |
| Walls | 3 |
| Infill | 15% grid |
| Supports | **None** — the cup's underside is 45° |

**Not printed yet.** Clearances are checked on the mesh, not in hand.
