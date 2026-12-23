board_padding=0.2;
board_cube_width=19.6 + board_padding;
board_cube_length=58.7 + board_padding;
board_cube_height=9.5 + board_padding;



module board_cube() {
    cube([board_cube_width, board_cube_length, board_cube_height]);
}
wall_thickness = 2;
usb_hole_width=11.5;
usb_hole_length=wall_thickness+0.2;
usb_hole_height=7;

module board_housing() {
    difference() {
        cube([
            board_cube_width + wall_thickness, 
            board_cube_length + wall_thickness, 
            board_cube_height + wall_thickness
            ]);
        translate([wall_thickness/2, wall_thickness/2, wall_thickness])
        board_cube();
        translate([
            board_cube_width-usb_hole_width + wall_thickness/2,
            -wall_thickness/2,
            wall_thickness
        ])
        cube([
            usb_hole_width,
            usb_hole_length,
            usb_hole_height
        ]);
    }
    
}

pins_hole_length = board_cube_length * 0.7;
pins_hole_width = board_cube_width * 0.3;
pins_hole_left = board_cube_length * 0.26;

module board_lid() {
    difference() {
        union() {
            cube([
                board_cube_width + wall_thickness, 
                board_cube_length + wall_thickness, 
                wall_thickness
            ]);
            translate([wall_thickness/2, wall_thickness/2, wall_thickness/2])
            cube([
                board_cube_width, 
                board_cube_length, 
                wall_thickness
            ]);
        }
        translate([
            14.9,
            pins_hole_left,
            -1
        ])
        cube([
            pins_hole_width,
            pins_hole_length,
            100
        ]);
    }
}

board_housing();
translate([board_cube_width+4, 0, 0])
board_lid();
