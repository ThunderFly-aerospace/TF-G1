// Kryt pylonu rotorove hlavy. #258
//
// Zuzuje se smerem k rotorove hlave podle trojice trubek pylonu. Sklada se z predniho a zadniho dilu, takze jde
// nasadit bez rozebirani pylonu: dily se k sobe prisunou zepredu a zezadu a sesroubuji se ctyrmi srouby M3x16
// z boku. Objimky pritom sevrou predni trubky. Ty se smerem nahoru sbihaji, takze kryt drzi i ve svislem smeru.
//
// Snimac rychlosti TFPITOT01 v krytu neni, je nalepeny vpredu v hornim dilu rotorove hlavy 888_1029. Lezi nad
// hornim okrajem krytu, kabel vede vnitrkem krytu do trupu.
//
// Tvar pokracuje plynule z lemu horniho krytu trupu, ktery se kresli modulem pylon_collar() v 888_1025.
// Pocatek je v cover_pilon_position, vyska z se meri od osy trupu stejne jako v sestave.

include <../parameters.scad>
use <./lib/stdlib/naca4.scad>

draft = $preview;

split_offset = 16;          // delici rovina je za osou prednich trubek
lap_length = 8;             // preplatovani predniho dilu pres zadni
lap_thickness = 1.2;
lap_gap = 0.2;
rib_width = 2;
rib_height = 2*hull_wall_thickness;
collar_lip_thickness = 1.2;
clamp_height = 12;
clamp_screw_offset = 10.5;  // sroub za osou predni trubky
clamp_depth = 9;            // objimka presahuje osu trubky smerem dovnitr

// poloha os trubek ve vysce z, odpovida pipe_front() a pipe_rear() v sestave
pylon_axis_x = beam_patern*8.2 - cover_pilon_position;
function front_pipe(z) = let(k = z/height_of_vertical_tube)
    [pylon_axis_x - pilon_pipe_base_front_x*(1 - k) - pilon_pipe_head_front_x*k,
     pilon_pipe_base_front_y*(1 - k) + pilon_pipe_head_front_y*k];

// tvar krytu ve vysce z, nejsirsi misto (30 % delky) je u prednich trubek
function cover_length(z) = let(k = (z - cover_pilon_z[0])/(cover_pilon_z[1] - cover_pilon_z[0]))
    cover_pilon_length[0]*(1 - k) + cover_pilon_length[1]*k;
function cover_half_width(z) = front_pipe(z)[1] + pilon_pipe_diameter/2 + cover_pilon_pipe_clearance + hull_wall_thickness;

module pylon_cover_section(z, inset, draft)
    offset(delta = -inset)
        translate([front_pipe(z)[0] - 0.3*cover_length(z), 0])
            polygon(airfoil_data(naca = [0, 0, 2*cover_half_width(z)/cover_length(z)], L = cover_length(z), N = draft ? 50 : 150));

// teleso krytu mezi vyskami z1 a z2, zmensene o inset (dole a nahore muze byt ruzny)
module pylon_cover_body(inset = 0, draft = false, z1 = cover_pilon_joint_z, z2 = cover_pilon_z[1], inset2 = undef)
    hull(){
        translate([0, 0, z1]) linear_extrude(0.01) pylon_cover_section(z1, inset, draft);
        translate([0, 0, z2 - 0.01]) linear_extrude(0.01) pylon_cover_section(z2, is_undef(inset2) ? inset : inset2, draft);
    }

// Lem horniho krytu trupu 888_1025: vnejsi tvar lici s krytem pylonu, nahore je osazeni, na ktere se kryt nasadi.
module pylon_collar(draft = false){
    pylon_cover_body(0, draft, cover_pilon_z[0], cover_pilon_joint_z);
    pylon_cover_body(hull_wall_thickness + lap_gap, draft, cover_pilon_z[0], cover_pilon_joint_z + cover_pilon_joint_overlap);
}

module pylon_collar_cavity(draft = false){
    lip_inset = hull_wall_thickness + lap_gap + collar_lip_thickness;
    z = cover_pilon_joint_z - 5;
    translate([0, 0, -10]) linear_extrude(cover_pilon_z[0] + 10.01) pylon_cover_section(cover_pilon_z[0], hull_wall_thickness, draft);
    pylon_cover_body(hull_wall_thickness, draft, cover_pilon_z[0], z - 2);
    pylon_cover_body(hull_wall_thickness, draft, z - 2.01, z, inset2 = lip_inset);
    pylon_cover_body(lip_inset, draft, z - 0.01, cover_pilon_joint_z + cover_pilon_joint_overlap + 1);
    // osazeni je u prednich trubek vybrane
    pylon_cover_pipes(cover_pilon_pipe_clearance, 0, draft);
}

// trubky pylonu zvetsene o clearance, sweep je draha trubek pri nasazovani dilu
module pylon_cover_pipes(clearance, sweep = 0, draft = false){
    ends = [[each front_pipe(0), 0], [each front_pipe(height_of_vertical_tube), height_of_vertical_tube]];
    rear = [[pylon_axis_x - pilon_pipe_base_rear_x, 0, pilon_pipe_base_rear_z],
            [pylon_axis_x + pilon_pipe_head_rear_x, 0, height_of_vertical_tube]];
    for (e = [ends, [for (p = ends) [p[0], -p[1], p[2]]], rear])
        hull()
            for (p = e, s = [0, sweep])
                translate(p + [s, 0, 0])
                    cylinder(d = pilon_pipe_diameter + 2*clearance, h = 0.01, $fn = draft ? 16 : 60);
}

// prostor mezi rovinami rovnobeznymi s prednimi trubkami, x se meri od jejich osy
module along_front_pipes(x1, x2, z1 = 0, z2 = cover_pilon_z[1])
    hull()
        for (z = [z1, z2 - 0.01])
            translate([front_pipe(z)[0] + x1, -hull_y_size/2, z])
                cube([x2 - x1, hull_y_size, 0.01]);

// blok u leve i prave steny, nahore zkoseny, protoze se kryt tiskne vzhuru nohama
module wall_block(y, z, height)
    for (side = [-1, 1]) scale([1, side, 1])
        hull(){
            translate([0, y, z - height/2]) cube([cover_pilon_length[0], hull_y_size/2 - y, height]);
            translate([0, hull_y_size/2 - 0.01, z + height/2]) cube([cover_pilon_length[0], 0.01, hull_y_size/2 - y]);
        }

module clamp_blocks()
    for (z = cover_pilon_clamp_z)
        wall_block(front_pipe(z)[1] - clamp_depth, z, clamp_height);

module clamp_screws(draft)
    for (z = cover_pilon_clamp_z, side = [-1, 1]){
        face = front_pipe(z)[1] - clamp_depth;
        translate([front_pipe(z)[0] + clamp_screw_offset, side*face, z])
            rotate([-side*90, 0, 0]){
                translate([0, 0, -1]) cylinder(d = M3_screw_diameter, h = hull_y_size, $fn = draft ? 10 : 40);
                translate([0, 0, -1]) cylinder(d = M3_nut_diameter, h = M3_nut_height + 1.5, $fn = 6);
            }
    }

// dutina presahuje horni i dolni hranu krytu
module pylon_cover_cavity(inset, draft)
    pylon_cover_body(inset, draft, cover_pilon_joint_z - 1, cover_pilon_z[1] + 1);

module pylon_cover_skin(draft)
    difference(){
        pylon_cover_body(0, draft);
        pylon_cover_cavity(hull_wall_thickness, draft);
    }

module pylon_cover_top_rib(draft)
    intersection(){
        difference(){
            pylon_cover_body(hull_wall_thickness/2, draft);
            pylon_cover_cavity(hull_wall_thickness + rib_width, draft);
        }
        translate([-cover_pilon_length[0]/4, -hull_y_size/2, cover_pilon_z[1] - rib_height])
            cube([2*cover_pilon_length[0], hull_y_size, 10]);
    }

module part_888_1024_front(draft = false)
    difference(){
        union(){
            intersection(){
                union(){
                    pylon_cover_skin(draft);
                    difference(){
                        pylon_cover_top_rib(draft);
                        pylon_cover_pipes(1, 60, draft);
                    }
                }
                along_front_pipes(-cover_pilon_length[0], split_offset);
            }
            intersection(){
                pylon_cover_body(hull_wall_thickness/2, draft);
                clamp_blocks();
                along_front_pipes(-clamp_depth, -0.15);
            }
        }
        pylon_cover_pipes(0.2, 0, draft);
        clamp_screws(draft);
    }

module part_888_1024_rear(draft = false)
    difference(){
        union(){
            intersection(){
                union(){
                    pylon_cover_skin(draft);
                    difference(){
                        pylon_cover_top_rib(draft);
                        pylon_cover_pipes(1, -60, draft);
                    }
                }
                along_front_pipes(split_offset + lap_gap, cover_pilon_length[0]);
            }
            // preplatovani a objimky uvnitr predniho dilu
            intersection(){
                pylon_cover_body(hull_wall_thickness + lap_gap, draft);
                union(){
                    difference(){
                        along_front_pipes(split_offset - lap_length, split_offset + lap_length, cover_pilon_joint_z + cover_pilon_joint_overlap + 1,
                                          cover_pilon_z[1] - rib_height - lap_gap);
                        pylon_cover_body(hull_wall_thickness + lap_gap + lap_thickness, draft);
                    }
                    intersection(){
                        clamp_blocks();
                        along_front_pipes(0.15, split_offset + lap_length);
                    }
                }
            }
            // spojeni se stenou zadniho dilu
            intersection(){
                pylon_cover_body(hull_wall_thickness/2, draft);
                along_front_pipes(split_offset + lap_gap, split_offset + lap_length, cover_pilon_joint_z + cover_pilon_joint_overlap + 1);
                union(){
                    difference(){
                        pylon_cover_body(0, draft);
                        pylon_cover_body(hull_wall_thickness + lap_gap + lap_thickness, draft);
                    }
                    intersection(){
                        clamp_blocks();
                        along_front_pipes(0.15, split_offset + lap_length);
                    }
                }
            }
        }
        pylon_cover_pipes(0.2, 0, draft);
        clamp_screws(draft);
    }

module part_888_1024(draft = false){
    part_888_1024_front(draft);
    part_888_1024_rear(draft);
}

part_888_1024(draft);
