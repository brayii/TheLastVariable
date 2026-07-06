/// @function scr_unit_setup(unit)
/// @desc Assigns stats based on unit type.
/// Keeps all unit balancing in one place.

function scr_unit_setup(unit)
{
    // Default values shared by all units.
    unit.vision_range = 3;
    unit.detect_range = 3;

    unit.alerted = false;

    unit.last_seen_col = -1;
    unit.last_seen_row = -1;

    if (!variable_instance_exists(unit, "ai_role"))
	{
	    unit.ai_role = "defender";
	}

    switch (unit.unit_type)
    {
        case "rifle":

            // General purpose formation.
            unit.strength = 100;
            unit.move_range = 3;
            unit.attack_range = 2;
            unit.vision_range = 3;

        break;

        case "armor":

            // Mobile breakthrough unit.
            unit.strength = 125;
            unit.move_range = 4;
            unit.attack_range = 2;
            unit.vision_range = 4;

        break;

        case "recon":

            // Fast objective and scouting unit.
            unit.strength = 75;
            unit.move_range = 5;
            unit.attack_range = 1;
            unit.vision_range = 5;

        break;

        case "weapons":

            // Slow support unit with long range.
            unit.strength = 75;
            unit.move_range = 2;
            unit.attack_range = 3;
            unit.vision_range = 3;

        break;

        default:

            // Safe fallback values.
            unit.strength = 100;
            unit.move_range = 3;
            unit.attack_range = 2;
            unit.vision_range = 3;

        break;
    }
}