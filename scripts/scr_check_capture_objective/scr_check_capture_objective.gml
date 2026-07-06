/// @function scr_check_capture_objective()
/// @desc Checks whether the capture point has been captured.
/// Rule:
/// - Player must be exactly on the objective.
/// - Enemy contests if adjacent or on the objective.

function scr_check_capture_objective()
{
    if (!instance_exists(obj_capture_point))
    {
        return;
    }

    var objective = instance_find(obj_capture_point, 0);

    if (!instance_exists(objective))
    {
        return;
    }

    var player_on_objective = false;
    var enemy_contesting = false;

    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit))
        {
            continue;
        }

        // Player must stand directly on the capture point.
        if (unit.team == "player" &&
            unit.hex_col == objective.hex_col &&
            unit.hex_row == objective.hex_row)
        {
            player_on_objective = true;
        }

        // Enemy contests the objective from nearby.
        if (unit.team == "enemy")
        {
            var distance_to_objective = scr_hex_distance(
                unit.hex_col,
                unit.hex_row,
                objective.hex_col,
                objective.hex_row
            );

            if (distance_to_objective <= 1)
            {
                enemy_contesting = true;
            }
        }
    }

    // Capture only happens when the player is on the point
    // and no enemy is contesting it.
   if (player_on_objective && !enemy_contesting)
	{
	    if (objective.capture_turns < objective.required_capture_turns)
	    {
	        objective.capture_turns++;
	    }
	}
	else
	{
	    objective.capture_turns = 0;
	}

	if (objective.capture_turns >= objective.required_capture_turns)
	{
	    objective.captured = true;
	}
}