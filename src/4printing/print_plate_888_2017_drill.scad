//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

use <../888_2017_drill.scad>

translate([0, -20, 0]) part_888_2017_drill_bottom();
translate([0, 20, 0]) part_888_2017_drill_top();
