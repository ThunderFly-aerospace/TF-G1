//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

use <../888_2017.scad>


translate([0,  23, 0]) part_888_2017(left = 0, print_orientation = 1, draft = $preview);
translate([0, -23, 0]) rotate([0, 0, 180]) part_888_2017(left = 1, print_orientation = 1, draft = $preview);
