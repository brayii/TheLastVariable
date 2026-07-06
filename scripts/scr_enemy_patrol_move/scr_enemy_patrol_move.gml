/// @function scr_enemy_patrol_move(enemy_unit)
/// @desc Moves a patrol enemy one hex toward its current patrol target.
/// When it reaches the target, it switches to the other patrol point.

function scr_enemy_patrol_move(enemy_unit)
{
    if (!instance_exists(enemy_unit))
    {
        return;
    }

    var target_col;
    var target_row;

    if (enemy_unit.patrol_target == "a")
    {
        target_col = enemy_unit.patrol_a_col;
        target_row = enemy_unit.patrol_a_row;
    }
    else
    {
        target_col = enemy_unit.patrol_b_col;
        target_row = enemy_unit.patrol_b_row;
    }

    // Switch patrol target if already there.
    if (enemy_unit.hex_col == target_col && enemy_unit.hex_row == target_row)
    {
        enemy_unit.patrol_target = (enemy_unit.patrol_target == "a") ? "b" : "a";
        return;
    }

    var next_col = enemy_unit.hex_col;
    var next_row = enemy_unit.hex_row;

    // Move one hex toward the patrol target.
    if (target_col > enemy_unit.hex_col)
    {
        next_col++;
    }
    else if (target_col < enemy_unit.hex_col)
    {
        next_col--;
    }

    if (target_row > enemy_unit.hex_row)
    {
        next_row++;
    }
    else if (target_row < enemy_unit.hex_row)
    {
        next_row--;
    }

    // Keep the patrol inside the board.
    if (scr_hex_is_inside_grid(next_col, next_row))
    {
        enemy_unit.hex_col = next_col;
        enemy_unit.hex_row = next_row;
        scr_unit_update_position(enemy_unit);
    }
}