/// @function scr_check_recon_objective()
/// @desc Completes the mission when a Recon Team
/// remains inside the recon zone for one full turn.

function scr_check_recon_objective()
{
    if (!instance_exists(obj_recon_zone))
    {
        return false;
    }

    var recon_zone = instance_find(obj_recon_zone, 0);

    var unit_count = instance_number(obj_unit);
	
	var recon_on_zone = false;

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit))
        {
            continue;
        }

        // Only Recon Teams can complete this objective.
        if (unit.unit_type != "recon")
        {
            continue;
        }

        if (unit.hex_col == recon_zone.hex_col &&
            unit.hex_row == recon_zone.hex_row)
        {
            recon_on_zone = true;
			recon_zone.recon_turns++;

            // Needs 2 checks because the first end turn confirms arrival,
			// and the second end turn means the Recon Team held position for a full turn.
			if (recon_zone.recon_turns >= 2)
            {
                recon_zone.recon_complete = true;
                return true;
            }
        }
    }
	
	if (!recon_on_zone)
	{
	    recon_zone.recon_turns = 0;
	}

    return false;
}