// Vrtaci pripravky na trubky ramen zadniho podvozku (part_888_2017_pipe_front a part_888_2017_pipe_rear)
//
// Dolni konec trubky patri do part_888_2017 (#276), horni do part_888_2013 (#277). Otvory na obou koncich
// jsou rovnobezne: na trubku se nasadi oba pripravky, polozi se na rovnou desku a vrta se shora.

include <../parameters.scad>

// vzdalenosti otvoru od konce trubky, musi odpovidat part_888_2017_pipe_front a part_888_2017_pipe_rear
part_888_2017_drill_bottom_holes = [15, 35];
part_888_2017_drill_top_holes = [5, 20];

module part_888_2017_drill(holes, label){
    bottom = 2;                     // dno, o ktere se opre konec trubky
    width = tube_for_undercarriage_outer_diameter + 14;     // stejna u obou pripravku, aby lezely ve stejne vysce
    height = bottom + max(holes) + 10;

    difference(){
        translate([-width/2, -width/2, 0])
            cube([width, width, height]);

        translate([0, 0, bottom])
            cylinder(d = tube_for_undercarriage_outer_diameter, h = height, $fn = 100);

        for (hole = holes)
            translate([0, 0, bottom + hole])
                rotate([90, 0, 0])
                    cylinder(d = M3_screw_diameter, h = width + 1, center = true, $fn = 60);

        // popis na boku bez otvoru
        translate([width/2 - 0.4, 0, height/2])
            rotate([90, -90, 90])
                linear_extrude(1){
                    translate([0, 2, 0]) text("888_2017", halign = "center", size = 3.5);
                    translate([0, -5, 0]) text(label, halign = "center", size = 3.5);
                }
    }
}

module part_888_2017_drill_bottom() part_888_2017_drill(part_888_2017_drill_bottom_holes, "bottom");
module part_888_2017_drill_top() part_888_2017_drill(part_888_2017_drill_top_holes, "top");

translate([0, -20, 0]) part_888_2017_drill_bottom();
translate([0, 20, 0]) part_888_2017_drill_top();
