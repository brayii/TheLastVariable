/// @function scr_enemy_move_toward_nearest_player(enemy_unit)
/// @desc Moves an enemy one hex toward the nearest player unit.

function scr_enemy_move_toward_nearest_player(enemy_unit)
{
    if (!instance_exists(enemy_unit))
    {
        return false;
    }

    var target_unit = noone;
    var best_distance = 999999;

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

        if (distance_to_player < best_distance)
        {
            best_distance = distance_to_player;
            target_unit = possible_target;
        }
    }

    if (target_unit == noone)
    {
        return false;
    }

    var next_col = enemy_unit.hex_col;
    var next_row = enemy_unit.hex_row;

    if (target_unit.hex_col > enemy_unit.hex_col) next_col++;
    else if (target_unit.hex_col < enemy_unit.hex_col) next_col--;

    if (target_unit.hex_row > enemy_unit.hex_row) next_row++;
    else if (target_unit.hex_row < enemy_unit.hex_row) next_row--;

    if (scr_hex_is_inside_grid(next_col, next_row) &&
        !scr_hex_is_occupied(next_col, next_row, enemy_unit))
    {
        enemy_unit.hex_col = next_col;
        enemy_unit.hex_row = next_row;

        scr_unit_update_position(enemy_unit);
        return true;
    }

    return false;
}