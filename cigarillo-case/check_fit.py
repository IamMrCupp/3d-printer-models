#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Aaron Cupp
"""Check that the humidor's parts don't collide where they shouldn't.

    python3 cigarillo-case/check_fit.py

Each check renders an OpenSCAD intersection() of two parts in their assembled
positions and measures the overlap volume. A clean mesh check says nothing about
how the parts meet, and every fit bug this model has had was one of these:

  * closed      lid on base, closed: only the flat seam may touch (zero volume)
  * swing N     lid opened N degrees about the hinge axis: no overlap at all
  * grille      grille in the lid rim: only its four press-fit nubs may overlap
  * cigarillos  grille and lid vs. five cigarillos in their cradles: no overlap

Needs openscad on PATH (or $OPENSCAD) and trimesh (requirements-dev.txt).
Exit code 0 when every check passes.
"""
from __future__ import annotations

import os
import subprocess
import sys
import tempfile
from pathlib import Path

import trimesh

HERE = Path(__file__).resolve().parent
COMMON = HERE / "humidor_common.scad"
OPENSCAD = os.environ.get("OPENSCAD", "openscad")

TOUCH_MM3 = 0.01   # below this an overlap is a shared face, not a collision
NUB_MM3 = 5.0      # four grille nubs, ~0.35 x 1 x 4 mm each, minus clearance

LID_AT = "translate([0,ax[0],ax[1]]) rotate([-{a},0,0]) translate([0,-ax[0],-ax[1]]) lid();"
GRILLE_IN_LID = "translate([ri_x+grille_fit, ri_y+grille_fit, Hb-grille_t]) grille();"
CIGARILLOS = ("for (i=[0:count-1]) translate([wall+end_clr, wall+r+i*pitch, floor_t+r]) "
              "rotate([0,90,0]) cylinder(d=cig_d, h=cig_l);")


def overlap_mm3(a: str, b: str) -> float:
    """Volume of intersection(){a; b;}, 0.0 when OpenSCAD emits nothing."""
    src = f"include <{COMMON}>\nintersection() {{ {a} union() {{ {b} }} }}\n"
    with tempfile.TemporaryDirectory() as tmp:
        scad, stl = Path(tmp, "chk.scad"), Path(tmp, "chk.stl")
        scad.write_text(src)
        run = subprocess.run([OPENSCAD, "-o", str(stl), "--export-format", "binstl", str(scad)],
                             capture_output=True, text=True)
        # An empty intersection is the passing case; OpenSCAD reports it as an
        # error and writes no file.
        if "top level object is empty" in run.stderr.lower():
            return 0.0
        if run.returncode != 0:
            raise RuntimeError(f"openscad failed:\n{run.stderr}")
        if not stl.exists() or stl.stat().st_size <= 84:
            return 0.0
        mesh = trimesh.load(stl)
        if not len(mesh.faces):
            return 0.0
        vol = abs(float(mesh.volume))
        return 0.0 if vol != vol else vol   # NaN from a zero-thickness (seam) mesh


def main() -> int:
    checks = [("closed", "base();", LID_AT.format(a=0), TOUCH_MM3)]
    checks += [(f"swing {a}", "base();", LID_AT.format(a=a), TOUCH_MM3)
               for a in (10, 30, 60, 90, 120, 150)]
    checks += [
        ("grille", "lid();", GRILLE_IN_LID, NUB_MM3),
        ("cigarillos", CIGARILLOS, GRILLE_IN_LID + LID_AT.format(a=0), TOUCH_MM3),
    ]

    failed = 0
    for name, a, b, limit in checks:
        vol = overlap_mm3(a, b)
        ok = vol <= limit
        failed += not ok
        print(f"{'PASS' if ok else 'FAIL'}  {name:<11} overlap {vol:8.3f} mm³ (limit {limit})")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
