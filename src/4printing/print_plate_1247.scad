//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
use <../666_1247.scad>

part_666_1247_D(rotor_blade_AOA);

translate([0,75,12])
    rotate([180,0,0])
        part_666_1247_H(rotor_blade_AOA);




