/*
// Nastavení zobrazení
$vpr = [338, 0, 357];
$vpt = [180, 25, -18];
$vpd = 1280;
*/
//improving rendering speed.
draft = $preview;   // sets rendering quality to draft.
$fs = draft ? 5 : 0.5;
$fa = 10;

// Kapka zmensena o inset, tloustka steny je vsude stejna. #287
// Profil se odsazuje ve 2D pred rotaci. Zmenseni pomoci resize() davalo stenu s promennou tloustkou.
// Vysledek lezi ve stejnych souradnicich jako cela kapka, nic se uz neposouva.
module drop_inset(inset, draft)
    intersection(){
        rotate([0, 90, 0])
            rotate_extrude($fn = draft ? 50 : 200)
                rotate([0, 0, 90])
                    difference(){
                        offset(delta = -inset)
                            polygon(points = airfoil_data(naca = hull_airfoil_thickness, L = hull_drop_length, N = draft ? 50 : 200));
                        translate([-1, 0]) square(hull_drop_length + 2);
                    }

        // boky jsou seriznute na sirku krytu
        translate([-1, -hull_y_size, -hull_z_size/2 + inset])
            cube([hull_x_size + 2, 2*hull_y_size, hull_z_size - 2*inset]);
    }

//vnitřní kapka
module hollowing_skeleton(shell_thickness = hull_wall_thickness, draft = true)
    drop_inset(shell_thickness, draft);

//celá kapka
module drop(draft = true)
    drop_inset(0, draft);


//základní kapka
module drop_skin(draft = true){
    $fs = $preview ? 5 : 0.5; $fa = 10;

	difference(){
		drop(draft);
		hollowing_skeleton(hull_wall_thickness, draft);
	}

}




drop_skin(draft);

use <./lib/stdlib/naca4.scad>
include <../parameters.scad>
