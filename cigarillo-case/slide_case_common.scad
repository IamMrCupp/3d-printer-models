// slide_case_common — flat case for 5 Don Collins Quilambo cigarillos with a dovetail sliding lid that
// clicks shut over a ridge at the open end. No humidity pack (the lid is too
// thin for one); see humidor_common.scad for that.
//
// Parts: slide_case_base.scad (upright), slide_case_lid.scad (flat, wide face
// down). PETG, no supports. Tune `fit` if the lid binds or rattles.
//
// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright (c) 2026 Aaron Cupp

/* [Cigarillos] */
count   = 5;     // how many
cig_d   = 11.6;  // cigarillo diameter (mm) — measured 5 side by side = 58
cig_l   = 105;   // cigarillo length (mm)

/* [Clearances] */
clr     = 0.5;   // radial clearance around each cigarillo
end_clr = 2.5;   // extra length at each end
fit     = 0.25;  // lid-to-groove clearance per side
detent_h = 0.3;  // click bump height (0 = off)

/* [Walls] */
wall    = 3.0;   // side/end walls (needs to be > lip + ~1.5)
floor_t = 1.6;
lid_t   = 2.0;
lip     = 1.2;   // how far the lid tucks into each side wall
rib_t   = 1.2;   // divider thickness between cradles
rib_frac = 0.65; // divider height as fraction of cradle height

$fn = 72;

// ---- derived ----
r     = cig_d/2 + clr;
pitch = 2*r + rib_t;
cav_w = count*2*r + (count-1)*rib_t;
cav_l = cig_l + 2*end_clr;
cav_h = 2*r + 0.6;
rib_h = 2*r*rib_frac;

W  = cav_w + 2*wall;
Lo = cav_l + 2*wall;
H  = floor_t + cav_h + lid_t;
lid_len = Lo - wall - fit;

// cradle cavity, origin at cavity corner, z=0 at floor top
module cavity(h) {
  for (i = [0:count-1]) {
    translate([0, r + i*pitch, r]) rotate([0,90,0]) cylinder(r=r, h=cav_l);
    translate([0, i*pitch, r]) cube([cav_l, 2*r, h - r]);
  }
  translate([0, 0, rib_h]) cube([cav_l, cav_w, h - rib_h]);
}

// YZ trapezoid (wide at bottom) extruded along +X, centred on y=0
module dovetail(w_top, w_bot, t, len) {
  rotate([90,0,90]) linear_extrude(len)
    polygon([[-w_bot/2,0],[w_bot/2,0],[w_top/2,t],[-w_top/2,t]]);
}

module ridge(rr, w) { // half-cylinder ridge across Y
  rotate([90,0,0]) cylinder(r=rr, h=w, center=true);
}

module base() {
  difference() {
    cube([Lo, W, H]);
    translate([wall, wall, floor_t]) cavity(cav_h + lid_t + 1);
    // lid groove, open at the x = Lo end
    translate([wall, W/2, floor_t + cav_h])
      dovetail(cav_w + 2*fit, cav_w + 2*lip + 2*fit, lid_t + 0.01, Lo);
  }
  // click ridge on top of the open-end wall
  if (detent_h > 0)
    intersection() {
      translate([Lo - wall/2, W/2, floor_t + cav_h - 1 + detent_h]) ridge(1, cav_w*0.5);
      translate([Lo - wall, 0, floor_t + cav_h]) cube([wall, W, 2]);
    }
}

module lid() {
  difference() {
    dovetail(cav_w, cav_w + 2*lip, lid_t, lid_len);
    // matching groove for the click ridge (lid is closed when it seats)
    if (detent_h > 0)
      translate([Lo - wall/2 - wall, 0, -1 + detent_h]) ridge(1.1, cav_w*0.5 + 1);
    // thumb dimple near the pull end
    translate([lid_len - 10, 0, lid_t + 9 - 0.8]) sphere(r=9);
  }
}
