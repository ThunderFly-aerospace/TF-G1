//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>

use <../888_2027.scad>

rotate([0, 180, 0])
    part_888_2027(front = true, draft=false);

translate([-35, 0, 0])
rotate([0, 180, 180])
    part_888_2027(front = false, draft=false);
