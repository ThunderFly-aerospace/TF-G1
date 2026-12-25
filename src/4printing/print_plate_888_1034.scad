//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
draft = $preview;

use<../888_1034.scad>

translate([0, 0, 0]) part_888_1034(draft=draft);
translate([20, 0, 0]) part_888_1034(draft=draft);

translate([0, 40, 0]) part_888_1034(draft=draft);
translate([20, 40, 0]) part_888_1034(draft=draft);
