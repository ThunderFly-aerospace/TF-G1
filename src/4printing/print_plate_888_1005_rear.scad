//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 2%)
//@set_slicing_parameter(top_solid_layers, 4)
//@set_slicing_parameter(bottom_solid_layers, 4)

include <../../parameters.scad>
use <../888_1005.scad>

draft = $preview;

rotate([0, -90, 0])
	part_888_1005_rear();
