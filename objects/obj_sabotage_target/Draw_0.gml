// Red S marks the sabotage target.
draw_set_color(destroyed ? c_gray : c_red);
draw_circle(x, y, 14, false);

draw_set_color(c_black);
draw_text(x - 5, y - 8, "S");