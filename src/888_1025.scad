
// Nastavení zobrazení
/*$vpr = [ 80.90, 0.00, 27.10 ];
$vpt = [ 307.28, 104.40, -30.79 ];
$vpd = 1433.98;
*/
//improving rendering speed.
draft = $preview;   // sets rendering quality to draft.
$fs = draft ? 5 : 0.5;
$fa = 10;


module cover_screw(position_number, top = true, draft = true){
    $fs = $preview ? 5 : 0.5; $fa = 10;
    //funkce

    height = top? main_tube_outer_diameter/4: -main_tube_outer_diameter/4;
    position = top? top_screw_position[position_number] : bottom_screw_position[position_number];
    distance_top = hull_drop_length * surface_distance(x = position/hull_drop_length, naca = hull_airfoil_thickness, open = false);
    //echo (distance_top);

    // Pokud je sroub umisten v serizle plose
    if (distance_top >= (hull_z_size)/2){
        distance_top = hull_z_size/2;
        translate([position, height, -distance_top]){
                cylinder(h = 40, r = M3_screw_diameter/2, $fn = draft ? 7 : 20, center = true);
            translate([- M3_nut_diameter/2, 0, M3_nut_height + 2*hull_wall_thickness])
                cube([M3_nut_diameter, M3_nut_diameter+15, M3_nut_height]);
            translate([0, 0, M3_nut_height + 2*hull_wall_thickness])
                cylinder(h = M3_nut_height, d = M3_nut_diameter, $fn = 6);
        }

    //final if
    } else {
        union(){
            translate([position, height, -distance_top])
                rotate([0,surface_angle(x = position/hull_drop_length, naca = hull_airfoil_thickness, open = false),0])
                    union(){
                        cylinder(h = 40, r = M3_screw_diameter/2, $fn = draft ? 7 : 20, center = true);
                        translate([- M3_nut_diameter/2, 0, 2*M3_nut_height + 2*hull_wall_thickness])
                            cube([M3_nut_diameter,M3_nut_diameter+15,M3_nut_height]);
                        translate([0,0, 2*M3_nut_height + 2*hull_wall_thickness])
                            cylinder(h = M3_nut_height, r = M3_nut_diameter/2, $fn = 6);
                    }
        }
    }
}


/////////////////////////////////////
// Otvory v dolnim krytu pro podvozek a trubky. Kazdy otvor je draha dilu pri snimani krytu dolu,
// proto pokracuje az k horni hrane. Souradnice jsou stejne jako v lib/assembly.scad.
// expand zvetsuje otvory pro vytvoreni lemu.
module cover_chassis_openings(expand = 0){
    moving = cover_chassis_clearance + expand;
    fixed = cover_pipe_clearance + expand;
    lift = 100;                 // jak daleko nad dil otvor pokracuje, vzdy pres horni hranu krytu
    arm_travel = 60;            // natoceni ramene od vysunuteho tlumice nahoru, vetsi nez dovoli zdvih tlumice

    module swept_up() hull() for(z = [0, lift]) translate([0, 0, z]) children();

    chassis_position = [beam_patern*9.5, 0, -beam_thickness_below];

    translate(chassis_position)
        for(side = [-1, 1], front = [true, false]){
            joint = [front? -chassis_baselength_f: chassis_baselength_r, side*chassis_top_bearing_position_y, -chassis_top_bearing_position_z];
            holder_direction = [front? -chassis_pipe_baselength_f: chassis_pipe_baselength_r, -side*chassis_pipe_wheelbase, chassis_height];

            // osa trubky, viz part_888_2017_pipe_front a part_888_2017_pipe_rear
            pipe_x = front? -chassis_pipe_baselength_r - beam_patern/2 + part_888_2017_pipe_mount_offset[0]/2 - global_clearance
                          :  chassis_pipe_baselength_f - beam_patern/2 - part_888_2017_pipe_mount_offset[0]/2 + global_clearance;
            pipe_start = [(front? -1: 1)*part_888_2017_pipe_mount_offset[0], side*chassis_wheelbase/2, -chassis_height + part_888_2017_pipe_mount_offset[2]];
            pipe_vector = [pipe_x, -side*(chassis_pipe_wheelbase - chassis_top_bearing_position_y/2), chassis_height + 2];

            // trubka ramene
            swept_up()
                for(angle = [0, arm_travel/2, arm_travel])
                    translate(joint) rotate([side*angle, 0, 0]) translate(-joint)
                        for(u = [0.55, 0.95])
                            translate(pipe_start + u*pipe_vector)
                                sphere(d = tube_for_undercarriage_outer_diameter + 2*moving, $fn = 24);

            // drzak trubky 888_2013
            swept_up()
                for(angle = [0, arm_travel/2, arm_travel])
                    translate(joint) rotate([side*angle, 0, 0])
                        orientate(holder_direction) rotate([0, 90, 90]){
                            rotate([90, 0, 0]) cylinder(d = 20 + 2*moving, h = 20 + 3*M4_screw_head_height + 2*moving, center = true, $fn = 24);
                            translate([0, -9 - moving, -9 - moving]) cube([50 + moving, 18 + 2*moving, 18 + 2*moving]);
                        }
        }

    // pricne trubky tlumicu part_888_2016_pipe
    translate(chassis_position + [0, 0, beam_main_pipe_thickness/2 + beam_min_wall])
        for(x = [-beam_patern/2, beam_patern/2])
            swept_up()
                translate([x, 0, 0]) rotate([90, 0, 0])
                    cylinder(d = tube_for_undercarriage_outer_diameter + 2*fixed, h = chassis_suspension_basewidth, center = true, $fn = 24);

    // ocasni trubky
    for(side = [-1, 1])
        swept_up()
            translate([beam_length - beam_patern*2, side*tail_pipe_distance/2, -2*(beam_main_pipe_thickness + beam_vertical_space_between_pipes)])
                rotate([0, 90, 0])
                    cylinder(d = tube_for_undercarriage_outer_diameter + 2*fixed, h = beam_patern*4, $fn = 24);

    // paka serva a tahlo rizeni predniho kola, osa serva je v x = 0
    swept_up()
        translate([0, 0, -beam_thickness_below - 65 - 9]){
            cylinder(d = 10 + 2*moving, h = 10, $fn = 24);
            for(angle = [-20, 0, 20])
                rotate(angle) translate([0, -25, 0]) cylinder(d = 6 + 2*moving, h = 10, $fn = 24);
        }

    // roh serva rizeni
    swept_up()
        translate([-5, -12, -beam_thickness_below - 65 - 9])
            cube([20 + moving, 28 + moving, 10]);
}

// prostor limcu 888_1005 a part_888_1005_rear, lemy dolniho krytu do nej nesmi zasahovat
module cover_collar_space()
    for(x = [[25, beam_patern*8.75], [beam_length - 10, beam_length + 50]])     // pred zadnim limcem by zbyly jen odstepky lemu
        translate([x[0] - 1, -hull_z_size/2, -beam_thickness_below - 1])
            cube([x[1] - x[0] + 2, hull_z_size, beam_thickness_below + 2]);

// prevod ze souradnic sestavy do souradnic krytu
module from_assembly_position()
    rotate([90, 0, 0])
        translate([engine_holder_beam_depth, 0, 0])
            rotate([180, 0, 0])
                children();

/////////////////////////////////////
module part_888_1025(draft = true, top = true){
    $fs = $preview ? 5 : 0.5; $fa = 10;


    beta = 90 - trailing_edge_angle(naca = hull_airfoil_thickness); // calculate the angle of trailing edge
    trailing_wall= 1/(cos(beta)); //calculate lenght of wall cut relative to wall thickness


    union(){
        difference(){
            union(){
                difference(){
                    union(){
                        //základní kapka
                        intersection(){
                            union(){
                                drop(draft);
                                translate([cover_pilon_position,0,0])
                                    rotate ([-90,0,0])
                                        translate ([hull_wall_thickness,0,0])
                                            resize([170 - hull_wall_thickness - trailing_wall*hull_wall_thickness - trailing_wall*global_clearance - global_clearance ,(170*cover_pilon_naca/100) - 2*hull_wall_thickness - 2*global_clearance ,200], auto=true)
                                                airfoil(naca = cover_pilon_naca, L = 170, N = draft ? 30 : 100, h = draft ? 30 : 100, open = false);
                            }

                            if (top == true){
                                translate([0,0,- hull_z_size/2])
                                    cube([hull_drop_length, hull_y_size, hull_z_size]);
                            }
                            else{
                                translate([0,-hull_y_size,- hull_z_size/2])
                                    cube([hull_drop_length, hull_y_size, hull_z_size]);
                            }
                        }
                    }
                    difference(){
                        translate([hull_wall_thickness,0,0])
                            hollowing_skeleton(hull_wall_thickness, draft);

                        // materiál pro šrouby mezi díly 2 a 3
                        rotate([45,0,0])
                          translate([hull_drop_length * (top_cover_division[3]/hull_drop_length), hull_drop_length * surface_distance(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false),0])
                            scale([1.8, 1, 1])
                              sphere (r = 20, $fs = 0.5, $fa = 10);

                        rotate([-45,0,0])
                          translate([hull_drop_length * (top_cover_division[3]/hull_drop_length), hull_drop_length * surface_distance(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false),0])
                            scale([1.8, 1, 1])
                              sphere (r = 20, $fs = 0.5, $fa = 10);

                        //přední stěna Z+ global_clearance for two fold manifold error fix
                        translate([0, global_clearance/2, width_of_engine_holder/2 ])
                          cube([top_cover_division[1], hull_y_size, hull_wall_thickness]);

                        //přední stěna Z-
                        translate([0, global_clearance/2, - hull_wall_thickness - width_of_engine_holder/2])
                          cube([top_cover_division[1], hull_y_size, hull_wall_thickness]);

                        // lemy pro výztuhu a slepení
                        difference(){
                            union(){

                                //lemy pro slepení dílů ve směru délky krytu (v podélném směru)
                                translate([top_cover_division[1] - hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([top_cover_division[2] - hull_wall_thickness,main_tube_outer_diameter/2 + coupling_wall_thickness + global_clearance,-hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                // zdvojený lem u šroubového spoje
                                translate([top_cover_division[3] - hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + global_clearance,-hull_z_size])
                                    cube([hull_wall_thickness * 2, hull_y_size, hull_z_size*2]);

                                translate([top_cover_division[4], main_tube_outer_diameter/2 + coupling_wall_thickness + global_clearance, -hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([top_cover_division[5], main_tube_outer_diameter/2 + coupling_wall_thickness + global_clearance, -hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                // dělící lemy spodního krytu
                                translate([bottom_cover_division[1] - hull_wall_thickness, - hull_y_size - main_tube_outer_diameter/2 - thickness_between_tubes - global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([bottom_cover_division[2] - hull_wall_thickness, - hull_y_size - main_tube_outer_diameter/2 - thickness_between_tubes - global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([bottom_cover_division[3], - hull_y_size - main_tube_outer_diameter/2 - thickness_between_tubes - global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([bottom_cover_division[4], - hull_y_size - main_tube_outer_diameter/2 - thickness_between_tubes - global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);

                                translate([bottom_cover_division[5], - hull_y_size - main_tube_outer_diameter/2 - thickness_between_tubes - global_clearance, - hull_z_size])
                                    cube([hull_wall_thickness, hull_y_size, hull_z_size*2]);




                                //podélná výztuha boční
                                for (i = [1:6])
                                {
                                    rotate([i*180/6,0,0])
                                       translate([top_cover_division[1],0,-hull_z_size*2])
                                            cube([top_cover_division[5] - top_cover_division[1], hull_wall_thickness, 4*hull_z_size]);
                                }

                                //  prostřední horizontální lem
                                translate([0,-hull_wall_thickness,-hull_z_size/2])
                                    cube([hull_x_size, 2*hull_wall_thickness, hull_z_size]);

                                // spodní a horní podélná výztuha použitá pro slepení
                                translate([0,-hull_z_size,-hull_wall_thickness])
                                     cube([hull_x_size, hull_z_size*2, 2*hull_wall_thickness]);

                                // malé výztuhy v přední části krytu
                                translate([0,0,width_of_engine_holder/2 + hull_wall_thickness])       // výztuha v přední části krytu
                                    rotate([-48,0,0])
                                        cube([top_cover_division[1], hull_wall_thickness, hull_z_size]);

                                mirror([0,0,1])
                                translate([0,0,width_of_engine_holder/2 + hull_wall_thickness])       // výztuha v přední části krytu
                                    rotate([-48,0,0])
                                        cube([top_cover_division[1], hull_wall_thickness, hull_z_size]);
                            }
                            //pro lepení - odstranění kusu lemů  z díry pro horní otvor
                            translate ([cover_pilon_position + 2*hull_wall_thickness,-10,0])
                                rotate ([-90,0,0])
                                    resize([170 - 2*hull_wall_thickness - trailing_wall*hull_wall_thickness - trailing_wall*global_clearance  - global_clearance - trailing_wall*hull_wall_thickness ,(170*cover_pilon_naca/100) - 2*hull_wall_thickness - 2*hull_wall_thickness - 2*global_clearance ,200], auto=true)
                                       airfoil(naca = cover_pilon_naca, L = 170, N = draft ? 50 : 100, h = 200, open = false);

                           // odstranění výztuhy v místě držáku předního motoru
                           translate ([-global_clearance,-hull_y_size , - width_of_engine_holder/2])
                               cube([ top_cover_division[1] + global_clearance, 2* hull_y_size, width_of_engine_holder]);

                           translate ([0,hull_y_size/4 ,0])
                               rotate ([0,90,0])
                                  cylinder(d = width_of_engine_holder, h = width_of_engine_holder);

                           translate([ribbon_width + hull_wall_thickness, 0, 0])
                                hollowing_skeleton(ribbon_width, draft);

                           if (top == false)
                               from_assembly_position() cover_collar_space();
                        }
                    }
                }

                // lem kolem otvoru pro podvozek, vedle limce pro nej neni misto
                if (top == false)
                    intersection(){
                        difference(){
                            drop(draft);
                            translate([ribbon_width + hull_wall_thickness, 0, 0])
                                hollowing_skeleton(ribbon_width, draft);
                        }
                        translate([0, -hull_y_size, -hull_z_size/2])
                            cube([hull_drop_length, hull_y_size - beam_thickness_below - global_clearance, hull_z_size]);
                        from_assembly_position() cover_chassis_openings(expand = 2*hull_wall_thickness);
                    }
            }

            //engine holder
            translate ([-global_clearance,-hull_y_size , - width_of_engine_holder/2])
                cube([ top_cover_division[1] + global_clearance, 2* hull_y_size, width_of_engine_holder]);

            translate ([0,hull_y_size/4 ,0])
                rotate ([0,90,0])
                   cylinder(d = width_of_engine_holder, h = width_of_engine_holder);

            //for rotor pilon
            translate ([cover_pilon_position+2*hull_wall_thickness,-10,0])
                rotate ([-90,0,0])
                    resize([170 - 2*hull_wall_thickness  - trailing_wall*hull_wall_thickness - trailing_wall*global_clearance  - global_clearance - trailing_wall*hull_wall_thickness ,(170*cover_pilon_naca/100) - 2*hull_wall_thickness - 2*hull_wall_thickness - 2*global_clearance ,200], auto=true)
                        airfoil(naca = cover_pilon_naca, L = 170, N = draft ? 30 : 100, h = 200, open = false);

            // díry pro šrouby ke spojení krytu
            rotate([45,0,0])
                translate([hull_drop_length * (top_cover_division[3]/hull_drop_length), hull_drop_length * surface_distance(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false),0])
                    translate([7,-5,0])
                        rotate([0,0,(15 + surface_angle(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false))])
                            rotate([90,0,-90])
                                bolt(size = 3, length = 12, pocket = true, head_pocket_size = 35, nut_pocket_size = 35);

            rotate([-45,0,0])
                translate([hull_drop_length * (top_cover_division[3]/hull_drop_length), hull_drop_length * surface_distance(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false),0])
                    translate([7,-5,0])
                        rotate([0,0,(15 + surface_angle(x = top_cover_division[3]/hull_drop_length, naca = hull_airfoil_thickness, open = false))])
                            rotate([90,0,-90])
                                bolt(size = 3, length = 12, pocket = true, head_pocket_size = 35, nut_pocket_size = 35);

            //šrouby lemu
            if (top == true){
                for (position_number = [1:6])   // 6 je zadni limec part_888_1005_rear
                {
                    cover_screw(position_number, top = true, draft = draft);
                    mirror([0,0,1])
                        cover_screw(position_number, top = true, draft = draft);
                }
            }
            else{
                for (position_number = [1:6])   // 6 je zadni limec part_888_1005_rear
                {
                    cover_screw(position_number, top = false, draft = draft);
                    mirror([0,0,1])
                        cover_screw(position_number, top = false, draft = draft);
                }

                from_assembly_position() cover_chassis_openings();
            }

        //final difference
        }
    }
//konec model celek
}



module part_888_1025_part_A(part_number, draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;

    beta = 90 - trailing_edge_angle(naca = hull_airfoil_thickness); // calculate the angle of trailing edge
    trailing_wall= 1/(cos(beta)); //calculate lenght of wall cut relative to wall thickness

    division_position = top_cover_division[part_number];
    previous_division = top_cover_division[part_number - 1];

    part_lenght = division_position - previous_division;
    lock_width = 10;
    part_flip = 4;  // část od které se otáčí pořadí zámků.

    if (part_number < part_flip) {
        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft);
                    translate([previous_division + global_clearance/100,-20,0])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([previous_division - lock_length + hull_wall_thickness, main_tube_outer_diameter,0])
                                   cube([lock_length, hull_y_size, lock_width/2]);
                            //čtverec pro zámek Z+
                            translate([previous_division - lock_length + hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + 3*hull_wall_thickness, main_tube_outer_diameter ])
                                    cube([lock_length, lock_width, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky
                }

            //final union
            }

            //zámky odečtení
            if (part_number != (part_flip-1)){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - lock_length - global_clearance/2 + hull_wall_thickness, main_tube_outer_diameter,- global_clearance/2])
                                cube([lock_length + global_clearance/2, hull_y_size, lock_width/2 + global_clearance]);
                            //čtverec pro zámek Z+
                            translate([division_position - lock_length - global_clearance/2 + hull_wall_thickness,main_tube_outer_diameter/2 + coupling_wall_thickness - global_clearance/2 + 3*hull_wall_thickness, 0])
                                cube([lock_length + global_clearance/2, lock_width + global_clearance, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }

        //final difference
        }
    }
    else{       // pokud jde o díl až za prostředním dělením.

        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft);
                    translate([previous_division - global_clearance/100, -20,0])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - hull_wall_thickness, main_tube_outer_diameter, 0])
                                    cube([lock_length, hull_y_size, lock_width/2]);
                            //čtverec pro zámek Z+
                            translate([division_position - hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + 3*hull_wall_thickness, main_tube_outer_diameter])
                                    cube([lock_length, lock_width, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky
                }
            //final union
            }

            if (part_number != part_flip){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                //zámky odečtení
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([previous_division - hull_wall_thickness, main_tube_outer_diameter/2, - global_clearance/2])
                                cube([lock_length + global_clearance/2, hull_y_size, lock_width/2 + global_clearance]);
                            //čtverec pro zámek Z+
                            translate([previous_division - hull_wall_thickness,main_tube_outer_diameter/2 + coupling_wall_thickness - global_clearance/2 + 3*hull_wall_thickness, main_tube_outer_diameter])
                                cube([lock_length + global_clearance/2, lock_width + global_clearance, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }
        //final difference
        }

    }
//final module
}


module part_888_1025_part_B(part_number, draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;
    beta = 90 - trailing_edge_angle(naca = hull_airfoil_thickness); // calculate the angle of trailing edge
    trailing_wall= 1/(cos(beta)); //calculate lenght of wall cut relative to wall thickness

    division_position = top_cover_division[part_number];
    previous_division = top_cover_division[part_number - 1];

    part_lenght = division_position - previous_division;
    lock_width = 10;
    part_flip = 4;  // část od které se otáčí pořadí zámků.

    if (part_number < part_flip) {
        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft);
                    translate([previous_division + global_clearance/100,-20,-150])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([previous_division - lock_length + hull_wall_thickness, main_tube_outer_diameter,-lock_width/2])
                                   cube([lock_length, hull_y_size, lock_width/2]);
                            //čtverec pro zámek Z-
                            translate([previous_division - lock_length + hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + 3*hull_wall_thickness, - hull_z_size - main_tube_outer_diameter])
                                    cube([lock_length, lock_width, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky
                }

            //final union
            }

            //zámky odečtení
            if (part_number != (part_flip-1)){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - lock_length - global_clearance/2 + hull_wall_thickness, main_tube_outer_diameter,-lock_width/2 - global_clearance/2])
                                cube([lock_length + global_clearance/2, hull_y_size, lock_width/2 + global_clearance]);
                            //čtverec pro zámek Z-
                            translate([division_position - lock_length - global_clearance/2 + hull_wall_thickness,main_tube_outer_diameter/2 + coupling_wall_thickness - global_clearance/2 + 3*hull_wall_thickness,- hull_z_size - main_tube_outer_diameter ])
                                cube([lock_length + global_clearance/2, lock_width + global_clearance, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }

        //final difference
        }
    }
    else{       // pokud jde o díl až za prostředním dělením.

        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft);
                    translate([previous_division - global_clearance/100, -20,-150])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - hull_wall_thickness, main_tube_outer_diameter, -lock_width/2])
                                    cube([lock_length, hull_y_size, lock_width/2]);
                            //čtverec pro zámek Z-
                            translate([division_position - hull_wall_thickness, main_tube_outer_diameter/2 + coupling_wall_thickness + 3*hull_wall_thickness, -hull_z_size ])
                                    cube([lock_length, lock_width, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky
                }
            //final union
            }

            if (part_number != part_flip){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                //zámky odečtení
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([previous_division - hull_wall_thickness, main_tube_outer_diameter/2, - lock_width/2 - global_clearance/2])
                                cube([lock_length + global_clearance/2, hull_y_size, lock_width + global_clearance]);
                            //čtverec pro zámek Z-
                            translate([previous_division - hull_wall_thickness,main_tube_outer_diameter/2 + coupling_wall_thickness - global_clearance/2 + 3*hull_wall_thickness, -hull_z_size])
                                cube([lock_length + global_clearance/2, lock_width + global_clearance, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }
        //final difference
        }

    }
//final module
}

// zamky zadnich dilu dolniho krytu, x je zacatek zamku, side = 1 pro dily D, -1 pro dily C
module bottom_cover_locks(x, side, length, width, draft)
    intersection(){
        drop_skin(draft);
        translate([x, 0, 0]){
            // polovicni zamek u svisleho lemu mezi dily C a D
            rotate([90, 0, 0])
                translate([0, side > 0? 0: -width/2, 0])
                    cube([length, width/2, hull_z_size]);
            for(angle = [30, 60])
                rotate([side > 0? angle: 180 - angle, 0, 0])
                    translate([0, -width/2, 0])
                        cube([length, width, hull_z_size]);
        }
    }

module part_888_1025_part_C(part_number, draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;
    beta = 90 - trailing_edge_angle(naca = hull_airfoil_thickness); // calculate the angle of trailing edge
    trailing_wall= 1/(cos(beta)); //calculate lenght of wall cut relative to wall thickness

    division_position = bottom_cover_division[part_number];
    previous_division = bottom_cover_division[part_number - 1];

    part_lenght = division_position - previous_division;
    lock_width = 10;
    part_flip = 4;  // část od které se otáčí pořadí zámků.

    if (part_number < part_flip) {
        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft, top = false);
                    translate([previous_division + global_clearance/100,-150,-150])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                if (part_number > 1)
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([previous_division - lock_length + hull_wall_thickness,0,0])
                                rotate([90,0,0])
                                    translate([0, -lock_width/2, 0])
                                       cube([lock_length, lock_width/2, hull_z_size]);

                            translate([previous_division - lock_length + hull_wall_thickness,0, 0])
                                rotate([30+90,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);

                            translate([previous_division - lock_length + hull_wall_thickness, 0, 0])
                                rotate([60+90,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);

                        //union
                        }
                    //intersection
                    }
                //union zámky
                }

            //final union
            }

            //zámky odečtení
            if (part_number != (part_flip-1)){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - lock_length + hull_wall_thickness,0,0])
                                rotate([90,0,0])
                                    translate([0, -lock_width/2, 0])
                                       cube([lock_length, lock_width/2, hull_z_size]);

                            translate([division_position - lock_length + hull_wall_thickness,0, 0])
                                rotate([30+90,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);

                            translate([division_position - lock_length + hull_wall_thickness, 0, 0])
                                rotate([60+90,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);
                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }

        //final difference
        }
    }
    else{       // pokud jde o díl až za prostředním dělením.

        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft, top = false);
                    translate([previous_division - global_clearance/100, -150, -150])
                        cube([part_lenght - global_clearance/100, 150, 150]);
                }

                //zámky přidané
                if (division_position < hull_x_size)
                    bottom_cover_locks(division_position - hull_wall_thickness, -1, lock_length, lock_width, draft);
            }

            if (part_number != part_flip)   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                bottom_cover_locks(previous_division - hull_wall_thickness, -1, lock_length + global_clearance/2, lock_width + global_clearance, draft);
        }
    }
//final module
}

module part_888_1025_part_D(part_number, draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;
    beta = 90 - trailing_edge_angle(naca = hull_airfoil_thickness); // calculate the angle of trailing edge
    trailing_wall= 1/(cos(beta)); //calculate lenght of wall cut relative to wall thickness

    division_position = bottom_cover_division[part_number];
    previous_division = bottom_cover_division[part_number - 1];

    part_lenght = division_position - previous_division;
    lock_width = 10;
    part_flip = 4;  // část od které se otáčí pořadí zámků.

    if (part_number < part_flip) {
        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft, top = false);
                    translate([previous_division + global_clearance/100,-150,0])
                        cube([part_lenght - global_clearance/100, 150*2, 150]);
                }

                //zámky přidané
                if (part_number > 1)
                    union(){
                        intersection(){
                            drop_skin(draft);
                            union(){
                                //čtverec pro zámek horní
                                translate([previous_division - lock_length + hull_wall_thickness, 0,0])
                                    rotate([90,0,0])
                                       cube([lock_length, lock_width/2, hull_z_size]);

                                translate([previous_division - lock_length + hull_wall_thickness, 0, 0])
                                    rotate([30,0,0])
                                        translate([0, -lock_width/2, 0])
                                            cube([lock_length, lock_width, hull_z_size]);

                                translate([previous_division - lock_length + hull_wall_thickness, 0, 0])
                                    rotate([60,0,0])
                                        translate([0, -lock_width/2, 0])
                                            cube([lock_length, lock_width, hull_z_size]);

                            //union
                            }
                        //intersection
                        }
                    //union zámky
                    }

            //final union
            }

            //zámky odečtení
            if (part_number != (part_flip-1)){   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                union(){
                    intersection(){
                        drop_skin(draft);
                        union(){
                            //čtverec pro zámek horní
                            translate([division_position - lock_length + hull_wall_thickness, 0, 0])
                                rotate([90,0,0])
                                    translate([0, 0, 0])
                                       cube([lock_length, lock_width/2, hull_z_size]);

                            translate([division_position - lock_length + hull_wall_thickness, 0, 0])
                                rotate([30,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);

                            translate([division_position - lock_length + hull_wall_thickness, 0, 0])
                                rotate([60,0,0])
                                    translate([0, -lock_width/2, 0])
                                        cube([lock_length, lock_width, hull_z_size]);

                        //union
                        }
                    //intersection
                    }
                //union zámky vlevo
                }
            }

        //final difference
        }
    }
    else{       // pokud jde o díl až za prostředním dělením.

        difference(){
            union(){
                //základní dělení pro tisk
                intersection(){
                    part_888_1025(draft, top = false);
                    translate([previous_division - global_clearance/100, -150, 0])
                        cube([part_lenght - global_clearance/100, 150, 150]);
                }

                //zámky přidané
                if (division_position < hull_x_size)
                    bottom_cover_locks(division_position - hull_wall_thickness, 1, lock_length, lock_width, draft);
            }

            if (part_number != part_flip)   // na společném lemu pro prostřední díl se otvory na zámky vynechávají.
                bottom_cover_locks(previous_division - hull_wall_thickness, 1, lock_length + global_clearance/2, lock_width + global_clearance, draft);
        }
    }
//final module
}





module position_888_1025(){
    $fs = $preview ? 5 : 0.5; $fa = 10;
    translate([-engine_holder_beam_depth, 0, 0]) // stejne jako limec 888_1005, aby sedely otvory pro srouby #260
        rotate([-90,0,0])
            children();
}




/*part_888_1025_part_D(1, draft);
/*part_888_1025_part_D(2, draft);

//translate([0,0,-10])
part_888_1025_part_B(1, draft);
*/


position_888_1025()
{
    part_888_1025(draft, top = false);
    part_888_1025(draft, top = true);
}

use <888_1000.scad>
use <lib/vector.scad>

use <./lib/stdlib/naca4.scad>
use <./lib/stdlib/bolts.scad>
include <../parameters.scad>
