draw_set_color(c_aqua);

if (captured)
{
    draw_set_color(c_green);
}

draw_circle(x, y, 12, false);

draw_set_color(c_black);
draw_text(x - 4, y - 8, "X");

draw_set_color(c_white);

if (obj_battle_controller.mission_type == "capture")
{
    draw_text(
        x - 20,
        y - 30,
        string(capture_turns) + "/" + string(required_capture_turns)
    );
}
else if (obj_battle_controller.mission_type == "defense")
{
    draw_text(
        x - 20,
        y - 30,
        string(defense_turns) + "/" + string(required_defense_turns)
    );
}