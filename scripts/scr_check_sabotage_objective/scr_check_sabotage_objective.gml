/// @function scr_check_sabotage_objective()
/// @desc Completes the mission when any player unit holds the sabotage target
/// for one full turn.

function scr_check_sabotage_objective()
{
    if (!instance_exists(obj_sabotage_target))
    {
        return false;
    }

    var target = instance_find(obj_sabotage_target, 0);

    var unit_count = instance_number(obj_unit);
	
	var player_on_target = false;

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit))
        {
            continue;
        }

        // Any player combat unit can sabotage for now.
        if (unit.team != "player")
        {
            continue;
        }

        if (unit.hex_col == target.hex_col &&
            unit.hex_row == target.hex_row)
        {
            player_on_target = true;
			target.sabotage_turns++;

            // Needs 2 checks:
            // first end turn = started planting charges
            // second end turn = held position for one full turn
            if (target.sabotage_turns >= 2)
            {
                target.destroyed = true;
                return true;
            }
        }
    }
	
	if (!player_on_target)
	{
	    target.sabotage_turns = 0;
	}

    return false;
}