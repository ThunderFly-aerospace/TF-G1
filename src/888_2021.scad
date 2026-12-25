
//VIDLICE PRO ZADNI KOLO

include <../parameters.scad>

cylinder_2_thickness = 1.5;

pipe_diameter = tube_for_undercarriage_outer_diameter;
pipe_holder_length = 0;
pipe_holder_thickness = pipe_diameter/2+3;

pipe_holder_distance = 20;
pipe_holder1_pos = -10;
pipe_holder2_pos = pipe_holder1_pos + pipe_holder_distance;
pipe_holder_space =3;


module part_888_2021(draft = true){

rotate([0, 90, 0]) translate([-chassis_fork_lenght, 0, -chassis_fork_thickness/2])
    difference() {
      union () {
        difference() {
            union () {
                cylinder(h=chassis_fork_thickness, d=2*chassis_fork_width+fork_wheel_width, $fn=draft? 30 : 120);

                translate([0,fork_wheel_width/2,0])
                    cube([chassis_fork_lenght+chassis_fork_length_overlap, chassis_fork_width, chassis_fork_thickness]);

                translate ([0,-(fork_wheel_width/2+chassis_fork_width),0])
                    cube([chassis_fork_lenght+chassis_fork_length_overlap, chassis_fork_width, chassis_fork_thickness]);

                // kostka pro diry pro drzak motoru
                //translate([chassis_fork_lenght - 75 - 5, -fork_wheel_width/2 - chassis_fork_thickness/2, 0])
                //    cube([10, fork_wheel_width+chassis_fork_thickness, chassis_fork_thickness]);
            }

            translate([0, 0, -10])
                cylinder( h=chassis_fork_thickness+20, d=fork_wheel_width, $fn=draft? 30 : 100);

            translate([0,-(fork_wheel_width/2),-10])
                cube ([2*chassis_fork_width+fork_wheel_width+20,fork_wheel_width,chassis_fork_thickness+20 ]);

            // dira pro pripevneni paky pro motor
            //translate([chassis_fork_lenght - 75, -fork_wheel_width/3, chassis_fork_thickness/2])
            //    rotate([90, 0, 0])
            //        cylinder(d = M3_screw_diameter, h = 30, $fn = 60);

            //translate([chassis_fork_lenght - 75, fork_wheel_width/3+30, chassis_fork_thickness/2])
            //    rotate([90, 0, 0])
            //        cylinder(d = M3_screw_diameter, h = 30, $fn = 60);

            //translate([chassis_fork_lenght - 75, 0, chassis_fork_thickness/2])
            //    rotate([90, 0, 0])
            //        cylinder(d = M3_nut_diameter, h = fork_wheel_width, $fn = 60, center = true);


            // Diry pro sroub smerem nahoru pro namotani gumicek
            //translate([-20, 0, chassis_fork_thickness/2])
            //    rotate([0, -90, 0])
            //        cylinder(d = M3_screw_diameter, h = 30, $fn = 60);

            //translate([-28, 0, chassis_fork_thickness/2])
            //    rotate([0, -90, 0])
            //        cylinder(d = M3_nut_diameter, h = 30, $fn = 6);

            //translate([-28+35, 0, chassis_fork_thickness/2])
            //    rotate([0, -90, 0])
            //        cylinder(d = M3_nut_diameter, h = 30, $fn = 60);

            //osa M4
            rotate ([90,0,0,]) {
                translate([chassis_fork_lenght, chassis_fork_thickness/2, 0])
                  cylinder (h=2*chassis_fork_width+fork_wheel_width+20, d=M4_screw_diameter, center=true, $fn=50);

                translate([chassis_fork_lenght, chassis_fork_thickness/2, -30 - (chassis_fork_screw_length-5)/2])
                  cylinder (h=30, d=M4_nut_diameter, $fn=6);

                translate([chassis_fork_lenght, chassis_fork_thickness/2,  (chassis_fork_screw_length-5)/2])
                  cylinder (h=30, d=M4_nut_diameter, $fn=50);
            }
        }

        //drzaky trubky - srouby M3
        /* difference() {
            translate([pipe_holder1_pos,fork_wheel_width/2, 0])
              cube ([pipe_holder_length, pipe_holder_thickness + chassis_fork_width, chassis_fork_thickness]);
            rotate ([0,90,0])
              translate([-chassis_fork_thickness/2, fork_wheel_width/2+chassis_fork_width+pipe_diameter/2+pipe_holder_space, 0])
                cylinder(h=chassis_fork_lenght*2, d=pipe_diameter, $fn=50, center = true);
        }

        difference() {
            translate([pipe_holder2_pos,fork_wheel_width/2+chassis_fork_width, 0])
              cube ([pipe_holder_length, pipe_holder_thickness, chassis_fork_thickness]);
            rotate ([0,90,0])
              translate([-chassis_fork_thickness/2, fork_wheel_width/2+chassis_fork_width+pipe_diameter/2+pipe_holder_space, 0])
                cylinder(h=chassis_fork_lenght*2, d=pipe_diameter, $fn=50, center = true);
        } */
      }
       rotate ([90,0,0]) {
          translate([pipe_holder2_pos + chassis_fork_lenght, chassis_fork_thickness/2, -fork_wheel_width])
            cylinder (h=fork_wheel_width, d=M4_screw_diameter, $fn=50);

          translate([pipe_holder2_pos + chassis_fork_lenght, chassis_fork_thickness/2, -(0.5*fork_wheel_width+M3_nut_height*2)])
            cylinder (h=chassis_fork_width, d=M4_nut_diameter, $fn=6);

          translate([pipe_holder1_pos + chassis_fork_lenght, chassis_fork_thickness/2, -fork_wheel_width])
            cylinder (h=fork_wheel_width, d=M4_screw_diameter, $fn=50);

          translate([pipe_holder1_pos + chassis_fork_lenght, chassis_fork_thickness/2, -(0.5*fork_wheel_width+M3_nut_height*2)])
            cylinder (h=chassis_fork_width, d=M4_nut_diameter, $fn=6);
      }
    }
}

module motor_holder(){
    motor_distance = 35;
    motor_offset = 12;
    tail_distance = 50;
    thickness = 4+3;

    shaft_width = 13;
    screw_radius = 25/2;
    encoder_radius = 19.05/2;
    engine_radius = 25/2;

    encoder_width = 30;
    encoder_length = 36;
    encoder_round = 17;
    encoder_wall = 3;

    difference(){
        union(){
            hull(){
                translate([0, -15, 0])
                    cube([motor_distance/2, 30, thickness]);
                translate([-tail_distance, 0, 0])
                    cylinder(d = 10, h = thickness);
                translate([motor_distance, 0, 0])
                    cylinder(d = 35, h = thickness);
            }

            translate([motor_distance, 0, 0])
                hull(){
                    intersection(){
                        translate([0, 0, 0])
                            cylinder(r = encoder_round+encoder_wall, h = thickness + motor_offset, $fn = 60);
                        translate([-25, -encoder_width/2-encoder_wall, 0])
                            cube([50, encoder_width+encoder_wall*2, motor_offset+thickness]);
                    }
                    translate([23+encoder_wall, -encoder_width/2-encoder_wall, 0])
                        cube([1, encoder_width+encoder_wall*2, thickness+motor_offset]);
                }

            //cylinder( d = 10, h = 10);

            translate([-tail_distance, 0, 0])
                cylinder(d = 10, h = 10);

        }

    cylinder(d = M3_screw_diameter, h = 20, $fn = 50);

    translate([-tail_distance, 0, 0])
        cylinder(d = M3_screw_diameter, h = 30, $fn = 50);

    translate([motor_distance, 0, 0]){


    	translate([0, 0, motor_offset+layer])
            cylinder(thickness + 10, d = shaft_width, $fn = 50);

        %translate([0, 0, thickness + motor_offset + global_clearance]) cylinder(h = 36, d = 30);

        for(i = [0:3]) {
    		rotate([0, 0, i * 90 + 45])
    		translate([screw_radius, 0, - 1])
    		union() {
    			cylinder(thickness + 2, d = M3_screw_diameter, $fn = 60);
    			//translate([0, 0, thickness - 1.5])
    			cylinder(thickness, d = M3_nut_diameter + 1);
    		}
    	}

    	//nut holes

        // pripevneni motoru
    	translate([engine_radius, 0, motor_offset])
    	union() {
    		translate([0, 0, M3_screw_head_height+global_clearance+layer]) cylinder(thickness + 2, d = M3_screw_diameter, $fn = 30);
    		translate([0, 0, 0]) cylinder(d = M3_nut_diameter, h = M3_screw_head_height+global_clearance, $fn = 60);
    	}
    	translate([-engine_radius, 0, motor_offset])
    	union() {
    		translate([0, 0, M3_screw_head_height+global_clearance+layer]) cylinder(thickness + 2, d = M3_screw_diameter, $fn = 30);
    		translate([0, 0, 0]) cylinder(d = M3_nut_diameter, h = M3_screw_head_height+global_clearance, $fn = 60);
    	}
    	translate([0, encoder_radius, motor_offset])

        // pripevneni enkoderu
        union() {
    		cylinder(thickness + 2, d = M3_screw_diameter, $fn = 30);
    		rotate([0, 0, 0])
    		translate([0, 0, 3]) cylinder(d = M3_nut_diameter, h = 10, $fn = 6);
    	}
    	translate([0, - encoder_radius, motor_offset])
    	union() {
    		cylinder(thickness + 2, d = M3_screw_diameter, $fn = 30);
    		rotate([0, 0, 0])
    		translate([0, 0,  3]) cylinder(d = M3_nut_diameter, h = 10, $fn = 6);
    	}
        translate([0, 0, -0.1])
        hull(){
            intersection(){
                translate([0, 0, 0])
                    cylinder(r = encoder_round, h = motor_offset, $fn = 60);
                translate([-25, -encoder_width/2, 0])
                    cube([50, encoder_width, motor_offset]);
            }
            translate([23, -encoder_width/2, 0])
                cube([1, encoder_width, motor_offset]);
        }
    }
}
}

module part_888_2021_drill(){
    difference(){
        cube([25, 25, pipe_holder_distance+pipe_holder_length], center = true);

        cylinder(d = tube_for_undercarriage_outer_diameter, h = pipe_holder_distance+20+global_clearance, $fn = 80, center = true);

        translate([0, 0, pipe_holder_distance/2])
            rotate([90, 0, 0])
                cylinder(d = M3_screw_diameter, h = 30, center = true, $fn = 80);

        translate([0, 0, -pipe_holder_distance/2])
            rotate([90, 0, 0])
                cylinder(d = M3_screw_diameter, h = 30, center = true, $fn = 80);
    }
}

part_888_2021();

//rotate([90, 0, 0]) cylinder(d = 110, h = 30, center = true)
//translate([49, 0, 50]) rotate([90, 0, 0]) cylinder(d = 30, h = 36, center = true);

//888_2021_drill();

//translate([0, 40, 70]) rotate([90, 0, 0]) motor_holder();
