//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
use <../888_2011.scad>
use <../888_2012.scad>


translate([-25, 0, 0]) part_888_2012();
translate([ 25, 0, 0]) part_888_2012();
translate([0 , 30, 0]) part_888_2011();
translate([0 , -30, 0]) part_888_2011();
