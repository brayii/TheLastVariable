/// @function scr_enemy_turn()
/// @desc Processes all enemy behavior.
/// Priority:
/// 1. Attack nearby player
/// 2. Patrol if assigned patrol role
/// 3. Defend objective

function scr_enemy_turn()
{
    var objective = scr_get_mission_objective();

    var enemy_count = instance_number(obj_unit);

    for (var e = 0; e < enemy_count; e++)
    {
        var enemy_unit = instance_find(obj_unit, e);

        if (!instance_exists(enemy_unit))
        {
            continue;
        }

        // Skip non-enemy units.
        if (enemy_unit.team != "enemy")
        {
            continue;
        }
		
		// Enemies always attack before moving.
		// This prevents alerted enemies from walking away when already in range.
		if (scr_enemy_try_attack(enemy_unit))
		{
		    continue;
		}
		
		scr_enemy_check_alert(enemy_unit);
		
		// Alerted enemies chase the nearest player.
		// This makes patrols react after spotting the player.
		if (enemy_unit.alerted)
		{
		    // If the player is currently visible,
		    // update the last known position.
		    if (scr_enemy_check_alert(enemy_unit))
		    {
		        scr_enemy_move_toward_nearest_player(enemy_unit);
		    }
		    else
		    {
		        scr_enemy_move_to_last_seen_position(enemy_unit);
		    }

		    continue;
		}

       
        // Patrol enemies move along their patrol route.
        if (enemy_unit.ai_role == "patrol")
        {
            scr_enemy_patrol_move(enemy_unit);
            continue;
        }

        // Defender AI requires an objective.
        if (objective == noone)
        {
            continue;
        }

        // Look for nearby player units.
        var nearby_player = noone;
        var nearby_distance = 999999;

        var unit_count = instance_number(obj_unit);

        for (var i = 0; i < unit_count; i++)
        {
            var possible_target = instance_find(obj_unit, i);

            if (!instance_exists(possible_target))
            {
                continue;
            }

            if (possible_target.team != "player")
            {
                continue;
            }

            var distance_to_player = scr_hex_distance(
                enemy_unit.hex_col,
                enemy_unit.hex_row,
                possible_target.hex_col,
                possible_target.hex_row
            );

            if (distance_to_player <= enemy_unit.detect_range &&
                distance_to_player < nearby_distance)
            {
                nearby_distance = distance_to_player;
                nearby_player = possible_target;
            }
        }

        // Move toward nearby player.
        if (nearby_player != noone)
        {
            var next_col = enemy_unit.hex_col;
            var next_row = enemy_unit.hex_row;

            if (nearby_player.hex_col > enemy_unit.hex_col)
            {
                next_col++;
            }
            else if (nearby_player.hex_col < enemy_unit.hex_col)
            {
                next_col--;
            }

            if (nearby_player.hex_row > enemy_unit.hex_row)
            {
                next_row++;
            }
            else if (nearby_player.hex_row < enemy_unit.hex_row)
            {
                next_row--;
            }

            if (scr_hex_is_inside_grid(next_col, next_row) &&
			    !scr_hex_is_occupied(next_col, next_row, enemy_unit))
			{
			    enemy_unit.hex_col = next_col;
			    enemy_unit.hex_row = next_row;

			    scr_unit_update_position(enemy_unit);
			}

            continue;
        }

        // No nearby player.
        // Move toward the objective.
        var next_col = enemy_unit.hex_col;
        var next_row = enemy_unit.hex_row;

        if (objective.hex_col > enemy_unit.hex_col)
        {
            next_col++;
        }
        else if (objective.hex_col < enemy_unit.hex_col)
        {
            next_col--;
        }

        if (objective.hex_row > enemy_unit.hex_row)
        {
            next_row++;
        }
        else if (objective.hex_row < enemy_unit.hex_row)
        {
            next_row--;
        }

        // Stay near the objective once reached.
        var distance_to_objective = scr_hex_distance(
            enemy_unit.hex_col,
            enemy_unit.hex_row,
            objective.hex_col,
            objective.hex_row
        );

        if (distance_to_objective > 1)
        {
            if (scr_hex_is_inside_grid(next_col, next_row) &&
			    !scr_hex_is_occupied(next_col, next_row, enemy_unit))
			{
			    enemy_unit.hex_col = next_col;
			    enemy_unit.hex_row = next_row;

			    scr_unit_update_position(enemy_unit);
			}
        }
    }
}