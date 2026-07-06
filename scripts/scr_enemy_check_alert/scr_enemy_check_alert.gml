/// @function scr_enemy_check_alert(enemy_unit)
/// @desc Returns true if a player is inside vision range.

function scr_enemy_check_alert(enemy_unit)
{
    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var player_unit = instance_find(obj_unit, i);

        if (!instance_exists(player_unit))
        {
            continue;
        }

        if (player_unit.team != "player")
        {
            continue;
        }

        var distance = scr_hex_distance(
            enemy_unit.hex_col,
            enemy_unit.hex_row,
            player_unit.hex_col,
            player_unit.hex_row
        );

        if (distance <= enemy_unit.vision_range)
        {
            enemy_unit.alerted = true;

			// Remember where the player was seen.
			enemy_unit.last_seen_col = player_unit.hex_col;
			enemy_unit.last_seen_row = player_unit.hex_row;
			
            return true;
        }
    }

    return false;
}