//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)


include <../../parameters.scad>
use <../888_2025.scad>

part_888_2025();
translate([0, 20, 0]) 
    part_888_2025();
