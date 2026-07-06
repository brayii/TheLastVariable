/// @function scr_check_defense_objective()
/// @desc Hold the objective for several turns.
/// Enemies contesting the objective reset progress.

function scr_check_defense_objective()
{
    if (!instance_exists(obj_capture_point))
    {
        return false;
    }

    var objective = instance_find(obj_capture_point, 0);

    var enemy_contesting = false;

    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit))
        {
            continue;
        }

        if (unit.team != "enemy")
        {
            continue;
        }

        var distance = scr_hex_distance(
            unit.hex_col,
            unit.hex_row,
            objective.hex_col,
            objective.hex_row
        );


        // Enemy on or adjacent to objective.
        if (distance <= 1)
        {
            enemy_contesting = true;
            break;
        }
    }	

    if (!enemy_contesting)
    {
        objective.defense_turns++;
    }
    else
    {
        // Lose all progress if the enemy reaches the objective.
        objective.defense_turns = 0;
    }

    return (objective.defense_turns >= objective.required_defense_turns);
}