terrain_type = global.TERRAIN_FOREST;

hex_col = 2;
hex_row = 8;

var pos = scr_hex_to_pixel(hex_col, hex_row);
x = pos.x;
y = pos.y;

// Register this forest in the terrain grid.
obj_battle_controller.terrain_grid[hex_col][hex_row] = global.TERRAIN_FOREST;
//show_debug_message(scr_get_terrain_at(hex_col, hex_row));