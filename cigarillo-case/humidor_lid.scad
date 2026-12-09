// humidor_lid — humidity-pack pocket, grille rim, front clasp, end knuckles.
// PRINT: as emitted, upside down (top face on the bed). No supports.
include <humidor_common.scad>
translate([0, 0, top]) rotate([180, 0, 0]) lid();
