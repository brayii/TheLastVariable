// White E marks the escort target.
draw_set_color(c_white);
draw_circle(x, y, 12, false);

draw_set_color(c_black);
draw_text(x - 5, y - 8, "E");

// Show remaining strength.
draw_set_color(c_white);
draw_text(x - 10, y + 16, string(strength));