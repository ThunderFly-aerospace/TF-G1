//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)
//@set_modificator(reinforcement)
//@set_slicing_parameter(fill_density, 40%, reinforcement)

include <../../parameters.scad>
use <../666_1028.scad>

draft = false;

rotate([0, 90, 0])
    part_666_1028_tube_mount(draft = draft);

// vic vyplne kolem sroubu a uchytu, netiskne se jako samostatny dil
module reinforcement()
    rotate([0, 90, 0])
        part_666_1028_modifiers_tube_mount();
