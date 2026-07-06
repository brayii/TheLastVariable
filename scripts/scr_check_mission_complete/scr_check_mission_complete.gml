/// @function scr_check_mission_complete()
/// @desc Checks the active mission type.

function scr_check_mission_complete()
{
	
    switch (obj_battle_controller.mission_type)
    {
        case "capture":
            scr_check_capture_objective();

            if (instance_exists(obj_capture_point))
            {
                var objective = instance_find(obj_capture_point, 0);
                return objective.captured;
            }

            return false;

        case "recon":
            return scr_check_recon_objective();

        case "defense":
            return scr_check_defense_objective();

        case "sabotage":
            return scr_check_sabotage_objective();

        case "escort":
            return scr_check_escort_objective();

        default:
            return false;
    }
}