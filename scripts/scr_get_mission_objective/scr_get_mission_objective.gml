/// @function scr_get_mission_objective()
/// @desc Returns the objective associated with the active mission.

function scr_get_mission_objective()
{
    switch (obj_battle_controller.mission_type)
    {
        case "capture":

            if (instance_exists(obj_capture_point))
            {
                return instance_find(obj_capture_point, 0);
            }

        break;

        case "recon":

            if (instance_exists(obj_recon_zone))
            {
                return instance_find(obj_recon_zone, 0);
            }

        break;

        case "defense":

            if (instance_exists(obj_capture_point))
            {
                return instance_find(obj_capture_point, 0);
            }

        break;

        case "escort":

            if (instance_exists(obj_extraction_zone))
            {
                return instance_find(obj_extraction_zone, 0);
            }

        break;

        case "sabotage":

            if (instance_exists(obj_sabotage_target))
            {
                return instance_find(obj_sabotage_target, 0);
            }

        break;
		
		default:
		break;
    }

    return noone;
}