/// @function scr_check_mission_failure()
/// @desc Mission fails when no player-controlled units remain.

function scr_check_mission_failure()
{
    var player_found = false;

    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (instance_exists(unit) && unit.team == "player")
        {
            player_found = true;
            break;
        }
    }

    return !player_found;
}