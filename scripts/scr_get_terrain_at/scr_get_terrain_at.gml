/// @function scr_get_terrain_at(col, row)
/// @desc Returns the terrain type stored in the battlefield terrain grid.

function scr_get_terrain_at(col, row)
{
    // Outside the battlefield is treated as plains for safety.
    if (!scr_hex_is_inside_grid(col, row))
    {
        return global.TERRAIN_PLAINS;
    }

    return obj_battle_controller.terrain_grid[col][row];
}