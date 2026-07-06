/// @function scr_enemy_move_to_last_seen_position(enemy_unit)
/// @desc Moves toward the last known player position.

function scr_enemy_move_to_last_seen_position(enemy_unit)
{
    var next_col = enemy_unit.hex_col;
    var next_row = enemy_unit.hex_row;

    if (enemy_unit.last_seen_col > enemy_unit.hex_col)
    {
        next_col++;
    }
    else if (enemy_unit.last_seen_col < enemy_unit.hex_col)
    {
        next_col--;
    }

    if (enemy_unit.last_seen_row > enemy_unit.hex_row)
    {
        next_row++;
    }
    else if (enemy_unit.last_seen_row < enemy_unit.hex_row)
    {
        next_row--;
    }

    if (scr_hex_is_inside_grid(next_col, next_row) &&
        !scr_hex_is_occupied(next_col, next_row, enemy_unit))
    {
        enemy_unit.hex_col = next_col;
        enemy_unit.hex_row = next_row;

        scr_unit_update_position(enemy_unit);
    }

    // Reached the search location.
    if (enemy_unit.hex_col == enemy_unit.last_seen_col &&
        enemy_unit.hex_row == enemy_unit.last_seen_row)
    {
        enemy_unit.alerted = false;
    }
}