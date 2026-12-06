motor_radius = 23 / 2;
//motor_length = 30;
motor_length = 2;

motor_grapper_width = 2;
motor_grapper_angle = 90;
motor_grapper_radius = motor_radius + motor_grapper_width;
motor_grapper_merge_angle = 25;

pcb_grapper_width = 2;
pcb_grapper_teeth = 2;
pcb_k = 0.4;
pcb_grapper_max_height = (spinner_radius + octocobler_height - motor_radius) * pcb_k;
pcb_grapper_inner_angle = 10;
pcb_grapper_inner_post = 5;

pcb_depth = 1.7;

linear_extrude(height=2)
    difference() {
        square([motor_radius * 2 + 4, 6], center=true);

        translate([motor_radius - (pcb_grapper_teeth + pcb_grapper_width) / 2, 0, 0])
            square([pcb_grapper_teeth + pcb_grapper_width, motor_length + 1.3], center=true);

        mirror()
            translate([motor_radius - (pcb_grapper_teeth + pcb_grapper_width) / 2, 0, 0])
                square([pcb_grapper_teeth + pcb_grapper_width, motor_length + 1.3], center=true);
    }
