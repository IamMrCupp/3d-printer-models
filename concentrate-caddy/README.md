# Concentrate caddy

![Concentrate caddy](preview.png)

A **square caddy for swabs, alcohol and trash**, the same 197.4 mm footprint and corner radius as the [concentrate jar tray](../concentrate-tray/) so the two sit side by side as a set.

**Not Gridfinity** — it sits on the table next to the tray.

## Parts

| Part | File | Size | Print |
|---|---|---|---|
| **One-piece** | `caddy_in_place.scad` | 197.4 × 197.4 × 65 mm | ×1 — caddy and bin in one print, no supports |
| **Caddy** | `caddy.scad` | 197.4 × 197.4 × 53 mm | ×1 — floor down, no supports |
| **Waste bin** | `waste_bin.scad` | 190.2 × 129.7 × 62 mm | ×1 — floor down, no supports |

Print **either** the one-piece **or** the caddy + waste bin, not both.

## One print or two

The one-piece leaves the caddy's floor out under the bin, so the bin prints on the bed inside its own bay. It's one plate instead of two and about 18% less plastic. The tradeoff: the bin stands on the table, so **it stays behind if you pick the caddy up**. Print the two parts if you carry it around.

Slicing the one-piece: **no brim inside the gap** — outside only — or it welds the bin in. When it's cool, push the bin up from underneath to free it.

## What goes where

- **Alcohol, back left:** a 54.5 mm square pocket, 50 mm deep, for a 200 ml push-down pump with a 53.5 mm square base. It's the same pocket as `bench-cleaning-station/bin_dispenser`.
- **Swabs, back right:** loose and standing on end in a 130.9 × 57.5 mm section. They lean when it runs low, same as in a jar.
- **Waste, across the front:** the bin lifts out, so emptying it doesn't mean tipping the alcohol. It stands about 12 mm above the caddy — that rim is the grip — and has 0.6 mm of clearance per side.

The bottle pocket sits 6 mm in from the outer faces instead of 3. Its corners are nearly square and the caddy's are radius 16, so at 3 mm it'd break out through the corner.

## Recommended print settings

| Setting | Value |
|---|---|
| Material | PETG or PLA |
| Layer height | 0.2 mm |
| Walls | 3 |
| Infill | 15% grid |
| Supports | **None** |

The caddy is a big flat part — use a brim if your first layer is marginal.

**Not printed yet.** Clearances are checked on the mesh, not in hand.
