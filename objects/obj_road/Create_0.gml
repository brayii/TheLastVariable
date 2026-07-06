hex_col = 3;
hex_row = 8;

var pos = scr_hex_to_pixel(hex_col, hex_row);
x = pos.x;
y = pos.y;

enum RoadState
{
    Building,
    Complete,
    Destroyed
}

state = RoadState.Building;

// Register this road in the terrain grid.
// Terrain rules read from the grid, not from object searches.
obj_battle_controller.terrain_grid[hex_col][hex_row] = global.TERRAIN_ROAD;

//show_debug_message(scr_get_terrain_at(hex_col, hex_row));