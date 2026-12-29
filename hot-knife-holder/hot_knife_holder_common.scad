// hot_knife_holder_common — a goblet for a capped Puffco Hot Knife, after a
// glass carb-cap stand. One cup or two on a shared foot.
//
// NO TOP-LEVEL GEOMETRY. The part files call goblet(1) or goblet(2).
//
// KNIFE SIZES ARE REPORTED, NOT CALIPERED (user, 2026-12-29, from retailers and
// r/puffco): newer version 131 x 11, original about 130 long and 13 across.
// So the bore is not a fit: 20 clears a 13 mm SQUARE corner to corner (18.4),
// and either version drops in loose, the way it does in the glass one.
//
// DEPTH IS WHAT STOPS IT FLOPPING. In a loose bore the knife leans until it
// touches the floor on one side and the rim on the other. Deeper = more upright.
// SPACING keeps two knives leaning straight at each other from touching.
//
// The knife goes in CAPPED, CAP UP. Nothing hot goes in the cup.
// For another tool, change BORE and DEPTH.
//
// PRINT: foot down, as emitted. No supports — the cup's underside is 45 degrees.
//
// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright (c) 2026 Aaron Cupp

/* [Knife — reported, not calipered] */
KNIFE_L  = 131;   // capped length
KNIFE_THIN = 11;  // newer version: the one that leans most
KNIFE_WIDE = 13;  // original: the one the bore must clear

/* [Cup] */
BORE  = 20;       // [8:0.5:40]
DEPTH = 55;       // [20:1:80]
WALL  = 2.4;      // [1.6:0.2:4]

/* [Stand] */
FOOT_D  = 60;     // [40:1:90]
FOOT_T  = 4;      // [3:0.5:8]
STEM_D  = 16;     // [10:1:24]
STEM_Z  = 14;     // [10:1:40] where the foot's curve meets the stem
SPACING = 50;     // [30:1:90] cup to cup on the double

$fn = 96;

CUP_R   = BORE/2 + WALL;
CUP_Z   = STEM_Z + CUP_R - STEM_D/2;   // 45 degree flare from stem to cup
FLOOR_Z = CUP_Z;                       // cup floor
H       = FLOOR_Z + DEPTH;
FLARE_R = FOOT_D/2 - 1.5;
SWEEP_Z = FOOT_T - 0.3;                // the sweep starts INSIDE the foot, so it crosses
                                       // the top face instead of lying on it (slivers)

// Worst-case lean of the thinner knife, and the clear gap left between two
// caps that lean straight at each other.
LEAN    = atan((BORE - KNIFE_THIN) / DEPTH);
CAP_GAP = SPACING - 2*(KNIFE_L*sin(LEAN) - (BORE - KNIFE_THIN)/2) - KNIFE_THIN;

assert(BORE > KNIFE_WIDE*sqrt(2), "Bore does not clear the wide knife corner to corner.");
assert(CAP_GAP > 0, str("Two leaning knives would touch: gap ", CAP_GAP));
echo(str("goblet ", FOOT_D, " foot x ", H, "; lean ", LEAN, " deg; cap gap ", CAP_GAP));

// Closed half-profile: up the outside, over the rounded lip, down the bore.
function _profile() = concat(
    [[0, 1], [FLARE_R, 1], [FLARE_R, SWEEP_Z]],
    [for (i = [1:16]) let(a = 90*i/16)           // concave sweep, foot to stem
        [FLARE_R - (FLARE_R - STEM_D/2)*sin(a), STEM_Z - (STEM_Z - SWEEP_Z)*cos(a)]],
    [[CUP_R, CUP_Z]],
    [for (i = [0:12]) let(a = 180*i/12)          // rounded lip
        [CUP_R - WALL/2 + WALL/2*cos(a), H - WALL/2 + WALL/2*sin(a)]],
    [[BORE/2, FLOOR_Z], [0, FLOOR_Z]]);

module _foot(n) {
    module slab(d, h) hull() for (i = [0:n-1]) translate([i*SPACING, 0]) cylinder(d = d, h = h);
    hull() { slab(FOOT_D, FOOT_T - 1); slab(FOOT_D - 2, FOOT_T); }
}

module goblet(n = 1) union() {
    _foot(n);
    for (i = [0:n-1]) translate([i*SPACING, 0]) rotate_extrude() polygon(_profile());
}
