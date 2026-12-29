// concentrate_caddy_common — swabs, alcohol pump and a lift-out waste bin, in
// the same square as concentrate-tray so the two sit side by side as a set.
//
// NO TOP-LEVEL GEOMETRY. The part files call caddy() and waste_bin().
//
//     back    | bottle |      swabs       |
//     front   |        waste bin          |
//
// THE BOTTLE POCKET IS THE BENCH ONE. Same 200 ml push-down pump as
// bench-cleaning-station/bin_dispenser: SQUARE, 53.5 across flats, +1.0
// clearance, 50 deep. Not re-derived here.
//
// THE BOTTLE SITS FURTHER IN THAN THE OTHER POCKETS, and has to. Its corner is
// nearly sharp and the caddy's is radius 16 — at the 3 mm wall used elsewhere
// the pocket breaks out through the outer corner. The assert below holds it.
//
// THE WASTE BIN LIFTS OUT so it can be emptied without tipping the alcohol. It
// stands PROUD of the caddy; that rim is the grip.
//
// SWABS stand on end, loose. Their length is not on calipers; what is known is
// that they clear an 81.1 mm span (MEASUREMENTS.md, 2026-09-07).
//
// PRINT IN PLACE (caddy_in_place) leaves the caddy's floor OUT under the bin, so
// the bin prints on the bed inside its own bay. With the floor there, the bin's
// bottom would be a 190 mm ceiling over a thin gap and would weld to it. The bin
// then stands on the table: pick the caddy up and the bin stays behind.
//
// PRINT: everything floor down, as emitted. No supports.
//
// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright (c) 2026 Aaron Cupp

/* [Footprint — matches concentrate-tray] */
SIDE   = 197.4;   // concentrate-tray's OX / OY
CORNER = 16;      // concentrate-tray's CORNER

/* [Bottle — measured, from bench-cleaning-station] */
BOTTLE     = 53.5;   // square base, across flats
BOTTLE_CLR = 1.0;
BOTTLE_R   = 2.0;    // pocket corner radius — keep <= the bottle's

/* [Body] */
WALL     = 3.0;   // [2:0.2:5]
FLOOR    = 3.0;   // [2:0.5:6]
DEPTH    = 50;    // [30:1:70] every pocket; matches the bench bottle's capture
BOTTLE_IN = 6.0;  // [3:0.5:12] bottle pocket's inset from the outer faces

/* [Waste bin] */
BIN_GAP   = 0.6;  // [0.3:0.1:1.5] per side, bin to pocket
BIN_WALL  = 1.6;  // [1.2:0.2:3]
BIN_FLOOR = 1.6;  // [1.2:0.2:3]
BIN_PROUD = 12;   // [6:1:30] stands above the caddy: the grip
BIN_CHAMF = 0.6;  // [0.2:0.1:1.2] print-in-place only: the bin's bottom edge steps in,
                  //   so a squashed first layer can't weld it to the caddy

$fn = 96;

H      = FLOOR + DEPTH;
POCKET = BOTTLE + BOTTLE_CLR;
IN_R   = CORNER - WALL;                 // inner radius where a pocket meets a corner

ROW_Y  = BOTTLE_IN + POCKET + WALL;     // back face to the waste pocket
SWAB_X = BOTTLE_IN + POCKET + WALL;     // left face to the swab pocket
SWAB_W = SIDE - SWAB_X - WALL;
SWAB_D = ROW_Y - 2*WALL;
WASTE_W = SIDE - 2*WALL;
WASTE_D = SIDE - ROW_Y - WALL;

BIN_W = WASTE_W - 2*BIN_GAP;
BIN_D = WASTE_D - 2*BIN_GAP;
BIN_H = DEPTH + BIN_PROUD;

// Material left between the bottle pocket's corner and the caddy's outer corner.
CORNER_WALL = CORNER - (sqrt(2)*(CORNER - BOTTLE_IN - BOTTLE_R) + BOTTLE_R);

assert(CORNER_WALL >= 2.4, str("Bottle pocket leaves ", CORNER_WALL, " mm at the outer corner."));
assert(min(SWAB_W, SWAB_D) > 0 && WASTE_D > 0, "Pockets do not fit the footprint.");
echo(str("caddy ", SIDE, " sq x ", H, "; bottle ", POCKET, " sq; swabs ", SWAB_W, " x ", SWAB_D,
         "; bin ", BIN_W, " x ", BIN_D, " x ", BIN_H, "; corner wall ", CORNER_WALL));

// w x d rounded rectangle, lower-left corner at the origin
module _rr(w, d, r) { translate([r, r]) offset(r) square([w - 2*r, d - 2*r]); }

// Origin at the FRONT-left outer corner, +y toward the back, so the bottle is
// back-left seen from the front. (Measuring y from the back mirrors the part.)
module caddy(open_bay = false) difference() {
    linear_extrude(H) _rr(SIDE, SIDE, CORNER);
    translate([0, 0, FLOOR]) linear_extrude(DEPTH + 1) {
        translate([BOTTLE_IN, SIDE - BOTTLE_IN - POCKET]) _rr(POCKET, POCKET, BOTTLE_R);
        translate([SWAB_X, SIDE - WALL - SWAB_D]) _rr(SWAB_W, SWAB_D, IN_R);
        translate([WALL, WALL]) _rr(WASTE_W, WASTE_D, IN_R);
    }
    if (open_bay) translate([WALL, WALL, -1]) linear_extrude(FLOOR + 2) _rr(WASTE_W, WASTE_D, IN_R);
}

module waste_bin() difference() {
    linear_extrude(BIN_H) _rr(BIN_W, BIN_D, IN_R - BIN_GAP);
    translate([BIN_WALL, BIN_WALL, BIN_FLOOR]) linear_extrude(BIN_H)
        _rr(BIN_W - 2*BIN_WALL, BIN_D - 2*BIN_WALL, IN_R - BIN_GAP - BIN_WALL);
}

// Same bin, standing on the bed, so FLOOR taller to keep the same grip.
module waste_bin_in_place() translate([WALL + BIN_GAP, WALL + BIN_GAP]) difference() {
    hull() {
        translate([BIN_CHAMF, BIN_CHAMF]) linear_extrude(1)
            _rr(BIN_W - 2*BIN_CHAMF, BIN_D - 2*BIN_CHAMF, IN_R - BIN_GAP - BIN_CHAMF);
        translate([0, 0, BIN_CHAMF]) linear_extrude(BIN_H + FLOOR - BIN_CHAMF)
            _rr(BIN_W, BIN_D, IN_R - BIN_GAP);
    }
    translate([BIN_WALL, BIN_WALL, BIN_FLOOR]) linear_extrude(BIN_H + FLOOR)
        _rr(BIN_W - 2*BIN_WALL, BIN_D - 2*BIN_WALL, IN_R - BIN_GAP - BIN_WALL);
}
