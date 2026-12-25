//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
draft = $preview;

use<../888_1031.scad>

translate([0, -20, 0]) rotate([-90, 0, 0]) part_888_1031(draft=draft);
mirror([0, 1, 0]) rotate([-90, 0, 0]) part_888_1031(draft=draft);
