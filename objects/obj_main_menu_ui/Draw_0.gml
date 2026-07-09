// Draw a simple placeholder menu UI until final art/UI styling exists.
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(room_width * 0.5, 220, "THE LAST VARIABLE");

draw_set_color(c_white);
draw_rectangle(start_x1, start_y1, start_x2, start_y2, false);

draw_set_color(c_black);
draw_text(room_width * 0.5, start_y1 + button_h * 0.5, "Start Campaign");

draw_set_color(c_white);
draw_rectangle(quit_x1, quit_y1, quit_x2, quit_y2, false);

draw_set_color(c_black);
draw_text(room_width * 0.5, quit_y1 + button_h * 0.5, "Quit Game");

draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);