$fn = 64;

spinner_radius = 25;
spinner_depth = 2;
spinner_outer_ring = 2;
spinner_hole = 10;

num_wings = 50;
wing_angle = 360 / num_wings;

rod_hole_radius = 1.5 / 2;
rod_radius = rod_hole_radius + 2;
rod_height = 2;

linear_extrude(height=rod_height) {

    difference() {
        end = 5;
        translate([-2.5, -3, 0])
            square([2 + 2 * 1.5 * end + end * (end + 1) / 10 + 10, 6]);
        for (i = [0:1:(end - 1)]) {
            radius = 1 + 0.1 * i;
            translate([(1.5 + 0.1 * i + 1.5 + 0.1 * (i + 1) + 2) * i, 0, 0]) {
                circle(
                    r=radius,
                    center=true
                );
            }
        }
    }
}
