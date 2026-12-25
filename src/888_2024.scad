//========== DRŽÁK VIDLICE ==========//

include <../parameters.scad>

holder_length = part_888_2024_holder_length;
holder_angle = part_888_2024_holder_angle;
joint_diameter = 40;
joint_height = part_888_2024_joint_height;
bearing_extension = 0;

module part_888_2024(orientate = 0) {
    rotate([atan((bearing_696_outer_diameter/2+material_around_bearing)/holder_length), 0, 0]*orientate)
    //rotate([atan(((holder_length) / (-bearing_696_outer_diameter/2-material_around_bearing) )), 0, 0])

    //translate([0, 0, 0])
    //#rotate([0, 90, 0])
    //cylinder(d = 10, h = 100, center = true);


    //translate([0, holder_length, -bearing_696_outer_diameter/2-material_around_bearing])
    //#rotate([0, 90, 0])
    //cylinder(d = 10, h = 100, center = true);

    translate([0, 0, -bearing_696_outer_diameter/2-material_around_bearing])
    difference() {
        union() {
            hull() {
                translate([joint_width/-2, 0, 0])
                    cube([joint_width, holder_length+bearing_extension, bearing_696_outer_diameter+material_around_bearing*2]);

                translate([0, 0, bearing_696_outer_diameter/2+material_around_bearing])
                    rotate([0, 90, 0])
                        cylinder(d=bearing_696_outer_diameter+material_around_bearing*2, h=joint_width, $fn=100, center=true);

                translate([0, holder_length, 0])
                    rotate([0, 90, 0])
                        cylinder(d=bearing_696_outer_diameter+material_around_bearing*2, h=joint_width, $fn=50, center=true);
            }

            translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
                rotate([-holder_angle, 0, 0])
                    cylinder(d=joint_diameter, h=joint_height, $fn=100);

            hull() {
                translate([-joint_width/2, holder_length-joint_diameter, 0])
                    cube([joint_width, joint_diameter*3/4, bearing_696_outer_diameter+material_around_bearing*2]);

                translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
                    rotate([-holder_angle, 0, 0])
                        cylinder(d=joint_diameter, h=joint_height/5, $fn=100);

                // kostka pro tahlo serva
                translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
                    rotate([-holder_angle, 0, 0])
                        translate([32, 0, -10])
                            cylinder(d = 10, h = 10);
                            //cube([joint_diameter/2+10, 10, 10]);

                translate([0, holder_length, 0])
                    rotate([0, 90, 0])
                        cylinder(d=bearing_696_outer_diameter+material_around_bearing*2, h=fork_wheel_width, $fn=50, center=true);
            }

            hull() {
                translate([0, holder_length, 0])
                    rotate([0, 90, 0])
                        cylinder(d=bearing_696_outer_diameter+material_around_bearing*2, h=fork_wheel_width, $fn=50, center=true);

                translate([0, holder_length, 0])
                    rotate([0, 90, 0])
                        cylinder(d=part_888_2025_washer_diameter, h=fork_wheel_width+chasis_fork_thickness-KBRM03_B-(sliding_insert_metal_width/2-part_888_2025_sliding_insert_overlap), $fn=50, center=true);
            }

            //doraz
            translate([-stop_width/2, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
                rotate([-holder_angle, 0, 0])
                    translate([0, -joint_diameter/2-stop_size, -40])
                        cube([stop_width, stop_size+10, joint_height+40]);
        }

        //výřez pro píst
        translate([(fork_wheel_width+chasis_fork_thickness-KBRM03_B-(sliding_insert_metal_width/2-part_888_2025_sliding_insert_overlap))/2, holder_length, 0])
            rotate([0, 90, 0])
                cylinder(d=part_888_2025_washer_diameter+3, h=100, $fn=50);
        translate([25+(fork_wheel_width+chasis_fork_thickness-KBRM03_B-(sliding_insert_metal_width/2-part_888_2025_sliding_insert_overlap))/2, holder_length, 0])
            rotate([-60, 0, 0])
                translate([0, 0, -25])
                    cube([50, part_888_2025_washer_diameter+3, 50], center = true);

        //šroub úchytu
        translate([0, 0, bearing_696_outer_diameter/2+material_around_bearing])
            rotate([0, 90, 0])
                cylinder(d=M6_screw_diameter+2, h=fork_wheel_width+10, $fn=20, center=true);

        //ložiska úchytu
        translate([-joint_width/2-0.1, 0, bearing_696_outer_diameter/2+material_around_bearing])
            rotate([0, 90, 0])
                cylinder(d=bearing_696_outer_diameter, h=bearing_696_thickness+0.1, $fn=60);
        translate([joint_width/2+0.1, 0, bearing_696_outer_diameter/2+material_around_bearing])
            rotate([0, -90, 0])
                cylinder(d=bearing_696_outer_diameter, h=bearing_696_thickness+0.1, $fn=60);

        //Osa pro pripevneni k hornimu dilu
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                cylinder(d=15, h=600, $fn=100, center=true);

        //ložiska pro otáčení celého podvozku
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([0, 0, joint_height-bearing_608_thickness+0.1])
                    cylinder(d=bearing_608_outer_diameter, h=bearing_608_thickness, $fn=100);
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([0, 0, joint_height-bearing_608_thickness*2-100-front_undercarriage_bearing_distance])
                    cylinder(d=bearing_608_outer_diameter, h=bearing_608_thickness+100, $fn=100);

        // osazeni pro loziska
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([0, 0, joint_height-bearing_608_thickness+0.1-0.5])
                    cylinder(d=17, h=bearing_608_thickness, $fn=100);
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([0, 0, joint_height-bearing_608_thickness*2-100-10+0.5])
                    cylinder(d=18, h=bearing_608_thickness+100, $fn=100);


        // Otvory pro tahlo
        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([31, 0, 0])
                   cylinder(d=M3_screw_diameter, h=600, $fn=100, center=true);


        translate([0, holder_length, bearing_696_outer_diameter+material_around_bearing*2])
            rotate([-holder_angle, 0, 0])
                translate([31, 0, -100-10])
                   cylinder(d=M3_nut_diameter, h=100, $fn=6);
                   //cylinder(d=14, h=600, $fn=100, center=true);



        //šroub pro připevnění pístů
        translate([0, holder_length, 0])
            rotate([0, 90, 0])
                cylinder(d=M3_screw_diameter, h=fork_wheel_width*5, $fn=20, center=true);

        //matky pro šroub pístů
        translate([fork_wheel_width/2, holder_length, 0])
            rotate([0, -90, 0])
                rotate([0, 0, 30])
                cylinder(d=M3_nut_diameter, h=M3_nut_height, $fn=6);
        translate([fork_wheel_width/2-M3_nut_height, holder_length, -M3_nut_pocket/2])
            cube([M3_nut_height, 100, M3_nut_pocket]);
        mirror([1, 0, 0]) {
        translate([fork_wheel_width/2, holder_length, 0])
            rotate([0, -90, 0])
                rotate([0, 0, 30])
                cylinder(d=M3_nut_diameter, h=M3_nut_height, $fn=6);
        translate([fork_wheel_width/2-M3_nut_height, holder_length, -M3_nut_pocket/2])
            cube([M3_nut_height, 100, M3_nut_pocket]);
        }

        //ložiska pro písty
        /* translate([-fork_wheel_width/2-0.1-2, holder_length, 0])
            rotate([0, 90, 0])
                cylinder(d=bearing_696_outer_diameter, h=bearing_696_thickness+0.1, $fn=50);
        translate([fork_wheel_width/2+0.1+10+2, holder_length, 0])
            rotate([0, -90, 0])
                cylinder(d=bearing_696_outer_diameter, h=bearing_696_thickness+0.1+10, $fn=50); */

        /*
        for(i = [1, -1])
        rotate([0, i*90, 0])
            translate([0, holder_length, fork_wheel_width/2 - bearing_696_thickness])
                cylinder(d=bearing_696_outer_diameter, h=bearing_696_thickness+0.1+20, $fn=50);


        //zářez pro 888_2025
        translate([25+fork_wheel_width/2+bearing_696_thickness/2, holder_length, 0])
            rotate([-60, 0, 0])
                translate([0, 0, -25])
                cube([50, bearing_696_outer_diameter, 50], center=true);
        */
    }
}



part_888_2024();
