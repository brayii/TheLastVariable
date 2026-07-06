// Hill terrain marker.
draw_set_color(c_gray);
draw_triangle(
    x - 10, y + 8,
    x, y - 10,
    x + 10, y + 8,
    false
);

draw_set_color(c_white);
draw_text(x - 5, y - 8, "H");