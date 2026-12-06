$fn = 64;

spinner_radius = 25;
octocobler_height = 3.2 + 2;

motor_radius = 23 / 2;
motor_length = 30;
//motor_length = 2;


motor_grapper_width = 2;
motor_grapper_angle = 90;
motor_grapper_radius = motor_radius + motor_grapper_width;
motor_grapper_merge_angle = 25;

pcb_grapper_width = 2;
pcb_grapper_teeth = 2;
pcb_k = 0.4;
pcb_grapper_max_height = (spinner_radius + octocobler_height - motor_radius)*pcb_k; 
pcb_grapper_inner_angle = 10;
pcb_grapper_inner_post = 5;


pcb_depth = 1.7; 



module grapper() {
  
  translate([0,-(pcb_grapper_teeth + pcb_depth),0]){
      polygon(points = [
          [0, 0], // bottom left
          [pcb_grapper_width,0],// bottom right
          [pcb_grapper_width,pcb_grapper_teeth + pcb_depth],// bottom right
          [pcb_grapper_width + sin(pcb_grapper_inner_angle) *( pcb_grapper_teeth + pcb_depth + pcb_grapper_max_height - 1) , pcb_grapper_teeth + pcb_depth + pcb_grapper_max_height - 1],
      
          [motor_radius - pcb_grapper_inner_post/2, pcb_grapper_teeth + pcb_depth + pcb_grapper_max_height - 1],      
          [motor_radius - pcb_grapper_inner_post/2, pcb_grapper_teeth + pcb_depth ],
          [motor_radius, pcb_grapper_teeth + pcb_depth ],
          [motor_radius, pcb_grapper_max_height + pcb_grapper_teeth + pcb_depth],

      
      
          [1, pcb_grapper_teeth + pcb_depth + pcb_grapper_max_height], // top right
          [0, pcb_grapper_teeth],
          [-pcb_grapper_teeth,pcb_grapper_teeth], // tooth
        ]);
    }
}

module motor_grapper() {
  k = 1.5;  
  polygon(
      [
        [cos(90-motor_grapper_angle/2)*motor_grapper_radius,sin(90-motor_grapper_angle/2)*motor_grapper_radius],
        [motor_grapper_radius*k,sin(90-motor_grapper_angle/2-motor_grapper_merge_angle*k)*motor_grapper_radius],
        [
          motor_grapper_radius*k - sin(motor_grapper_angle/2) * 2,
          sin(90-motor_grapper_angle/2-motor_grapper_merge_angle*k)*motor_grapper_radius - cos(motor_grapper_angle/2) * 2 
        ],
        [cos(90-motor_grapper_angle/2 - motor_grapper_merge_angle*1.4)*motor_grapper_radius,sin(90-motor_grapper_angle/2 - motor_grapper_merge_angle*1.4)*motor_grapper_radius],
    ]);    
}

linear_extrude(height = motor_length){
difference(){
union(){
translate([-motor_radius,0,0]){
  union(){
    translate([0,pcb_grapper_max_height,0]){
    square(size = [motor_radius*2, (spinner_radius + octocobler_height - pcb_grapper_max_height)]);
    }
  
    // pcb grapper
    grapper();
    translate([2*motor_radius,0,0]){
    mirror([1,0,0]){
        grapper();
    }
        }
  }
}  


// motor grapper
translate([0,spinner_radius + octocobler_height,0]){
  union() {
    difference() {
      circle(r=motor_grapper_radius);
      //hole
      polygon(
        [
          [0,0],
          [motor_grapper_radius,tan(90-motor_grapper_angle/2)*motor_grapper_radius],
          [-motor_grapper_radius,tan(90-motor_grapper_angle/2)*motor_grapper_radius],
      ]);    
    }
    //grapper
    motor_grapper();
    mirror([1,0,0]) {motor_grapper();}
  }
}
}
  translate([0,spinner_radius + octocobler_height,0]){
  circle(r= motor_radius);
  }
}
}

