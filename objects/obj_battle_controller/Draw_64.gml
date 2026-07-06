// Display mission status information.
draw_set_color(c_white);

if (mission_complete)
{
    draw_text(20, 20, "MISSION COMPLETE");
}
else if (mission_failed)
{
    draw_text(20, 20, "MISSION FAILED");
}
else
{
    var objective_text = "";

	switch (mission_type)
	{
	    case "capture":
	        objective_text = "OBJECTIVE: CAPTURE AND HOLD";
	    break;

	    case "recon":
	        objective_text = "OBJECTIVE: RECON TEAM TO ZONE";
	    break;

	    case "defense":
	        objective_text = "OBJECTIVE: DEFEND THE POINT";
	    break;

	    case "escort":
	        objective_text = "OBJECTIVE: ESCORT TO EXTRACTION";
	    break;

	    case "sabotage":
	        objective_text = "OBJECTIVE: SABOTAGE TARGET";
	    break;

	    default:
	        objective_text = "OBJECTIVE: UNKNOWN";
	    break;
	}

    // Check if the objective is being contested.
    if (instance_exists(obj_capture_point))
    {
        var objective = instance_find(obj_capture_point, 0);

        var enemy_nearby = false;

        var unit_count = instance_number(obj_unit);

        for (var i = 0; i < unit_count; i++)
        {
            var unit = instance_find(obj_unit, i);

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
                    enemy_nearby = true;
                    break;
                }
            }
        }

        if (enemy_nearby)
        {
            objective_text = "OBJECTIVE: CONTESTED";
        }
    }

    draw_text(20, 20, objective_text);
}

// Show player controls.
draw_text(20, 40, "SPACE: END TURN");