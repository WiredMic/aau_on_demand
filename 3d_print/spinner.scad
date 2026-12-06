
$fn = 64;

spinner_radius = 25;
spinner_depth = 2;
spinner_outer_ring = 2;
spinner_hole = 3;

num_wings = 50;
wing_angle = 360 / num_wings;

rod_hole_radius = 1.12;
rod_radius = rod_hole_radius + 3;
rod_height = 10;

module wing(start_angle = 0) {
    // wing
    rotate(start_angle, v=[0, 0, 1])
        intersection() {
            difference() {
                circle(r=spinner_radius);
                // cutout
                // first cutout
                translate(v=[0, -spinner_radius, 0]) {
                    square(
                        size=[
                            spinner_radius,
                            2 * spinner_radius,
                        ]
                    );
                }
            }

            // second cutout
            rotate(a=wing_angle, v=[0, 0, 1]) {
                translate(v=[0, -spinner_radius, 0]) {
                    square(
                        size=[
                            spinner_radius,
                            2 * spinner_radius,
                        ]
                    );
                }
            }
        }
}
;

difference() {
    union() {
        linear_extrude(height=spinner_depth) {
            // outer ring
                        union() {
                            difference() {
                                circle(r=spinner_radius);
                                circle(r=spinner_radius - spinner_outer_ring);
                            }

                            // inner ring
                            circle(r=spinner_radius - spinner_outer_ring - spinner_hole);

                            for (i = [0:2:num_wings]) {
                                wing(start_angle=wing_angle * i);
                            }
                        }
        }

        // rod
        cylinder(
            h=rod_height,
            r=rod_radius
        );
    }
    ;
    cylinder(
        h=rod_height * 10,
        r=rod_hole_radius,
        center=true
    );
}
;
