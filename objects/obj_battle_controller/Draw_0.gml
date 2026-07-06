// Draw the visible hex board.
// Colors show tactical information for the selected unit.
for (var row = 0; row < hex_rows; row++)
{
    for (var col = 0; col < hex_cols; col++)
    {
        var hex_pos = scr_hex_to_pixel(col, row);

        var visibility = visibility_grid[col][row];
		var is_visible = (visibility == 2);
		var is_known = (visibility == 1);

		var hex_color = c_dkgray;

		// Unknown: never scouted.
		if (visibility == 0)
		{
		    hex_color = c_black;
		}
		// Known: scouted before, not currently visible.
		else if (is_known)
		{
		    hex_color = make_color_rgb(45, 45, 45);
		}
		// Visible: currently seen.
		else if (is_visible)
		{
		    hex_color = c_dkgray;
		}

       if (selected_unit != noone && is_visible)
		{
		    var distance = scr_hex_distance(
		        selected_unit.hex_col,
		        selected_unit.hex_row,
		        col,
		        row
		    );

		    // Movement first.
		   if (selected_unit.unit_type == "weapons")
			{
			    // Attack first.
			    if (distance <= selected_unit.attack_range)
			    {
			        hex_color = c_red;
			    }

			    // Movement second, so blue wins for nearby movement tiles.
			    if (scr_reachable_has(reachable_tiles, col, row))
			    {
			        hex_color = c_blue;
			    }
			}
			else
			{
			    // Movement first.
			    if (scr_reachable_has(reachable_tiles, col, row))
			    {
			        hex_color = c_blue;
			    }

			    // Attack second, so red wins for normal units.
			    if (distance <= selected_unit.attack_range)
			    {
			        hex_color = c_red;
			    }
			}

		    // Selected unit hex always wins.
		    if (distance == 0)
		    {
		        hex_color = c_yellow;
		    }
		}

        scr_draw_hex(hex_pos.x, hex_pos.y, hex_size, hex_color);

        // Draw road marker after the hex so it stays visible.
        if (scr_get_terrain_at(col, row) == global.TERRAIN_ROAD)
        {
            draw_set_color(c_purple);
            draw_text(hex_pos.x - 6, hex_pos.y - 6, "R");
        }
    }
}

// Draw last known enemy position markers.
// These show where the player last had confirmed contact.
var unit_count = instance_number(obj_unit);

for (var i = 0; i < unit_count; i++)
{
    var unit = instance_find(obj_unit, i);

    if (!instance_exists(unit))
    {
        continue;
    }

    if (unit.team != "enemy")
    {
        continue;
    }

    // Only draw a marker if the enemy was seen before
    // but is not currently visible.
    if (unit.last_seen_col >= 0 &&
        obj_battle_controller.visibility_grid[unit.hex_col][unit.hex_row] != 2)
    {
        var pos = scr_hex_to_pixel(unit.last_seen_col, unit.last_seen_row);

        draw_set_color(c_white);
        draw_text(pos.x - 4, pos.y - 8, "?");
    }
}