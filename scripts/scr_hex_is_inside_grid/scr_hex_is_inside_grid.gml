/// @function scr_hex_is_inside_grid(col, row)
/// @desc Returns true if a hex coordinate is inside the battle grid.

function scr_hex_is_inside_grid(col, row)
{
    return col >= 0 &&
           row >= 0 &&
           col < obj_battle_controller.hex_cols &&
           row < obj_battle_controller.hex_rows;
}