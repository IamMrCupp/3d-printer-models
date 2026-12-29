// caddy_in_place — caddy and waste bin in ONE print, the bin already in its bay.
// PRINT: floor down, as emitted. No supports, no brim inside the gap.
//
// SPDX-License-Identifier: CC-BY-NC-4.0
// Copyright (c) 2026 Aaron Cupp
include <concentrate_caddy_common.scad>
caddy(open_bay = true);
waste_bin_in_place();
