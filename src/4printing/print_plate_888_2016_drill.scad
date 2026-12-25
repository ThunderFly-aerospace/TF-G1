//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
use <../888_2016.scad>

translate([0, -35, 0])
    part_888_2016_drill(draft=false);

translate([0, 35, 0])
    part_888_2016_drill(draft=false);

part_888_2016_drill_center(draft=false);
