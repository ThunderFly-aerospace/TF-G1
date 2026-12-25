//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>

use <../888_2019.scad>

part_888_2019(draft=$preview, rotate = true, support = false);

translate([0, 35, 0])
part_888_2019(draft=$preview, rotate = true, support = false);
