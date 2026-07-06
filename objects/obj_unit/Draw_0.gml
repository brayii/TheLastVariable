var _color;

// Enemy units are only shown when currently visible.
// Known tiles remember terrain, not current enemy positions.
if (team == "enemy")
{
    if (obj_battle_controller.visibility_grid[hex_col][hex_row] != 2)
    {
        exit;
    }
}

if (team == "enemy") {
    _color = c_red;
} else if (selected) {
    _color = c_yellow;
} else if (has_moved) {
    _color = c_gray;
} else {
    _color = c_lime;
}

draw_set_color(_color);
draw_circle(x,y,18,false);

draw_set_color(c_black);

switch(unit_type)
{
	case "rifle":
		draw_text(x-6,y-8,"R");
		break;

	case "armor":
		draw_text(x-6,y-8,"A");
		break;
		
	case "scout":
	case "recon":
		draw_text(x-6,y-8,"S");
		break;
		
	case "weapons":
		draw_text(x-6,y-8,"W");
		break;
		
	default:
		break;
}

// Display remaining combat strength.
// This allows the player to immediately see combat results.
draw_set_color(c_white);
draw_text(x - 10, y + 18, string(strength));