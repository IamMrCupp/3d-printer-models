// humidor_common — hinged cigarillo humidor for 5 Don Collins Quilambos (11.6 x 105), a 2-way humidity
// pack in the lid behind a snap-in vented grille, TPU gasket, M3 screw hinge
// with heat-set inserts, and a front clasp.
//
// Parts (one file each, already oriented for printing):
//   humidor_base.scad    PETG, upright
//   humidor_lid.scad     PETG, upside down (top face on the bed)
//   humidor_grille.scad  PETG, flat
//   humidor_gasket.scad  TPU 95A, flat
//
// Hinge: two M3 x 12 screws through the lid's end knuckles into M3 x 5
// heat-set inserts (hole 4.0) in the base's middle knuckle. Press the inserts
// in before assembling. base_hole = "tap" self-taps M3 x 16 instead.
//
// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright (c) 2026 Aaron Cupp

/* [Cigarillos] */
count   = 5;
cig_d   = 11.6;  // measured: 5 side by side = 58 mm
cig_l   = 105;

/* [Humidity pack] */
use_pack = true;
pack_w   = 61;   // HumiSmart (as measured). Boveda Size 8: 64 x 70
pack_l   = 103;
pack_t   = 3.25; // thickness when fresh
pack_slack = 1.0; // clearance around the pack (per side)
pack_head  = 0.75; // extra depth above the pack
top_t    = 1.6;  // lid top skin over the pocket

/* [Front clasp] */
clasp    = true;  // flexible tab on the lid that hooks under the base front edge
clasp_w  = 20;
clasp_t  = 1.4;
clasp_gap = 0.2;  // tab to base front face
hook     = 0.9;   // how far the hook reaches under the base
hook_slack = 1.0;  // generous reach past the base bottom edge (real prints vary)

/* [Grille] */
grille_t   = 1.2;
grille_fit = 0.15; // per side
nub      = 0.35;  // grille end-nub interference
catch_d  = 0.45;  // snap ledges on the lid rim that hold the grille in
catch_l  = 10;
slot_w     = 2.0;
slot_gap   = 2.0;
grille_frame = 3.0;

/* [Gasket] */
use_gasket  = true;
groove_w    = 1.4;
groove_d    = 1.2;
gasket_proud = 0.15; // how far the TPU gasket stands above the wall top (95A barely squishes)
gasket_fit   = 0.1; // per side

/* [Clearances] */
clr     = 0.5;   // radial clearance around each cigarillo
end_clr = 2.5;
head    = 1.8;   // room above the cigarillos (grille sits in here)
fit     = 0.2;   // rim-to-cavity clearance per side
base_detent = 0.4;  // dimples in the base (matches the v1 base — leave alone)
detent  = 0.55;  // lid click bump protrusion (0 = off)
detent_drop = -0.2; // NEGATIVE = lid bumps sit above the dimple centre, so the dimple pulls the lid down
                    // gasket's push seats them instead of popping them out

/* [Walls] */
wall    = 3.6;   // thick enough for the gasket groove
floor_t = 1.6;
rim_h   = 2.5;
rim_t   = 1.2;
rib_t   = 1.2;
rib_frac = 0.65;
front_ov = 1.2;  // lid overhang at the front (the clasp stands 0.4 proud of it as a thumb grip)

/* [Hinge] */
hinge_type = "screw";  // [screw, filament]
k_gap   = 0.4;
base_hole = "insert";  // [insert, tap]
insert_d = 4.0;  // M3 short insert hole (check your kit: 4.0–4.2)
insert_l = 6.0;
clear_d  = 3.4;
pilot_d  = 2.6;
head_d   = 6.0;
head_h   = 3.2;
end_k    = 10;
kr_screw = 4.5;
pin_d    = 2.0;
kr_fil   = 3.0;
knuckles = 5;

$fn = 72;

// ---- derived ----
screw = hinge_type == "screw";
kr    = screw ? kr_screw : kr_fil;

r     = cig_d/2 + clr;
pitch = 2*r + rib_t;
cav_w = count*2*r + (count-1)*rib_t;
cav_l = cig_l + 2*end_clr;
cav_h = 2*r + head;
rib_h = 2*r*rib_frac;

pocket_w = pack_w + 2*pack_slack;
pocket_l = pack_l + 2*pack_slack;
pocket_d = pack_t + pack_head;
lid_t = use_pack ? top_t + pocket_d : 3.0;

W  = cav_w + 2*wall;
Lo = cav_l + 2*wall;
Hb = floor_t + cav_h;
ax = [W + kr, Hb];
top = Hb + lid_t;

// rim interior (grille recess)
ri_x = wall + fit + rim_t;
ri_y = wall + fit + rim_t;
ri_l = cav_l - 2*fit - 2*rim_t;
ri_w = cav_w - 2*fit - 2*rim_t;

assert(!use_pack || pocket_w <= ri_w - 1, str("pack too wide: pocket ", pocket_w, " > rim interior ", ri_w - 1));
assert(!use_pack || pocket_l <= ri_l - 1, str("pack too long: pocket ", pocket_l, " > rim interior ", ri_l - 1));
assert(head >= grille_t + 0.4, "head must clear the grille");

fseg = (Lo - (knuckles-1)*k_gap) / knuckles;
segs = screw
  ? [[0, end_k, 1],
     [end_k + k_gap, Lo - 2*(end_k + k_gap), 0],
     [Lo - end_k, end_k, 1]]
  : [for (i = [0:knuckles-1]) [i*(fseg + k_gap), fseg, i % 2]];

module cavity(h) {
  for (i = [0:count-1]) {
    translate([0, r + i*pitch, r]) rotate([0,90,0]) cylinder(r=r, h=cav_l);
    translate([0, i*pitch, r]) cube([cav_l, 2*r, h - r]);
  }
  translate([0, 0, rib_h]) cube([cav_l, cav_w, h - rib_h]);
}

module axis_cyl(rr, x0=-1, len=Lo+2) {
  translate([x0, ax[0], ax[1]]) rotate([0,90,0]) cylinder(r=rr, h=len);
}

module knuckles(owner) {
  for (s = segs) if (s[2] == owner)
    intersection() {
      hull() {
        axis_cyl(kr, s[0], s[1]);
        if (owner == 0) translate([s[0], W - 0.01, Hb - 2*kr]) cube([s[1], 0.01, 2*kr]);
        // lid knuckle is boxed up to the lid top so it prints flat
        else translate([s[0], W, Hb]) cube([s[1], 2*kr, lid_t]);
      }
      translate([s[0] - 1, 0, 0]) cube([s[1] + 2, W + 3*kr, top]);
    }
  // lid knuckles: a solid bridge into the lid plate (above the seam only)
  if (owner == 1) for (s = segs) if (s[2] == 1)
    translate([s[0], W - 0.5, Hb + 0.5]) cube([s[1], 1, lid_t - 1]);
}

module hinge_holes(owner) {
  if (!screw) axis_cyl(pin_d/2);
  else if (owner == 0) {
    axis_cyl(pilot_d/2);
    if (base_hole == "insert") {
      axis_cyl(insert_d/2, end_k + k_gap - 0.01, insert_l);
      axis_cyl(insert_d/2, Lo - end_k - k_gap - insert_l + 0.01, insert_l);
    }
  } else {
    axis_cyl(clear_d/2);
    if (head_h > 0) {
      axis_cyl(head_d/2, -1, head_h + 1);
      axis_cyl(head_d/2, Lo - head_h, head_h + 1);
    }
  }
}

// gasket ring footprint, centred on the wall
module ring2d(width) {
  c = wall/2;
  rr = c;   // corner radius follows the wall centreline
  difference() {
    offset(r = width/2) offset(r = rr) offset(delta = -rr)
      translate([c, c]) square([Lo - 2*c, W - 2*c]);
    offset(r = -width/2) offset(r = rr) offset(delta = -rr)
      translate([c, c]) square([Lo - 2*c, W - 2*c]);
  }
}

bump_r = 0.8;
bump_xs = [Lo/3, 2*Lo/3];

module base() {
  difference() {
    union() {
      difference() {
        cube([Lo, W, Hb]);
        axis_cyl(kr + k_gap);
      }
      knuckles(0);
    }
    translate([wall, wall, floor_t]) cavity(cav_h + 1);
    hinge_holes(0);
    if (detent > 0) for (x = bump_xs)
      translate([x, wall + bump_r - base_detent - fit, Hb - rim_h/2]) sphere(r=bump_r + 0.1);
    if (use_gasket)
      translate([0, 0, Hb - groove_d]) linear_extrude(groove_d + 1) ring2d(groove_w);
  }
}

module lid() {
  difference() {
    union() {
      difference() {
        translate([0, -front_ov, Hb]) cube([Lo, W + front_ov, lid_t]);
        axis_cyl(kr + k_gap);
      }
      knuckles(1);
      // rim
      translate([0, 0, Hb - rim_h]) difference() {
        translate([wall + fit, wall + fit, 0])
          cube([cav_l - 2*fit, cav_w - 2*fit, rim_h + 0.01]);
        translate([ri_x, ri_y, -1]) cube([ri_l, ri_w, rim_h + 2]);
      }
      if (detent > 0) for (x = bump_xs)
        translate([x, wall + fit + bump_r - detent, Hb - rim_h/2 - detent_drop]) sphere(r=bump_r, $fn=30); // not 72: avoids slivers on the rim face
      if (use_pack) grille_catches();
      if (clasp) clasp_tab();
    }
    hinge_holes(1);
    if (use_pack) {
      // pack pocket, opening toward the cigarillos
      translate([Lo/2 - pocket_l/2, W/2 - pocket_w/2, Hb - 0.01])
        cube([pocket_l, pocket_w, pocket_d + 0.01]);
      // fingernail notch to pop the grille out (front rim, centre)
      translate([Lo/2 - 5, ri_y - 0.8, Hb - rim_h - 1]) cube([10, 1.6, rim_h + 1 - grille_t + 0.4]);
    }
  }
}

// triangular ledges on the rim's inner long faces, just under the grille:
// flat top holds the grille, sloped underside lets it snap in
module grille_catches() {
  zt = Hb - grille_t - 0.1;
  for (side = [0, 1]) for (xc = [Lo/2 - ri_l/3, Lo/2, Lo/2 + ri_l/3]) {
    y0 = side == 0 ? ri_y : ri_y + ri_w;
    dir = side == 0 ? 1 : -1;
    translate([xc - catch_l/2, y0, zt])
      rotate([90, 0, 90]) linear_extrude(catch_l)
        polygon([[0, 0], [dir*catch_d, 0], [0, -catch_d*1.3]]);
  }
}

// flexible tab down the base front face, hooking under the base floor
module clasp_tab() {
  x0 = Lo/2 - clasp_w/2;
  yi = -clasp_gap;            // tab inner face
  yo = yi - clasp_t;          // tab outer face, 0.4 proud of the lid front
  zt = top - 1;               // tab top, buried in the lid plate (no coplanar faces)
  zc = -hook_slack;           // hook's catching face
  translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(clasp_w)
    polygon([
      [yo, zt], [yi, zt], [yi, zc],                        // tab
      [hook, zc],                                          // catch face
      [yi, zc - (hook + clasp_gap)*1.4],                   // lead-in ramp
      [yo, zc - (hook + clasp_gap)*1.4]
    ]);
}

module grille() {
  gl = ri_l - 2*grille_fit;
  gw = ri_w - 2*grille_fit;
  n  = floor((gw - 2*grille_frame + slot_gap) / (slot_w + slot_gap));
  span = n*slot_w + (n-1)*slot_gap;
  difference() {
    cube([gl, gw, grille_t]);
    for (i = [0:n-1])
      translate([grille_frame + 2, gw/2 - span/2 + i*(slot_w + slot_gap), -1])
        hull() {
          translate([slot_w/2, slot_w/2, 0]) cylinder(d=slot_w, h=grille_t + 2, $fn=24);
          translate([gl - 2*grille_frame - 4 - slot_w/2, slot_w/2, 0]) cylinder(d=slot_w, h=grille_t + 2, $fn=24);
        }
  }
  // press-fit nubs on the short ends
  for (x = [-(grille_fit + nub - 0.15) , gl - 0.15]) for (y = [gw/3, 2*gw/3])
    translate([x, y - 2, 0]) cube([grille_fit + nub, 4, grille_t]);
}

module gasket() {
  linear_extrude(groove_d + gasket_proud) ring2d(groove_w - 2*gasket_fit);
}
