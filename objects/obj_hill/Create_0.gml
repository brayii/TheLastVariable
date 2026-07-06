terrain_type = global.TERRAIN_HILL;

hex_col = 1;
hex_row = 8;

var pos = scr_hex_to_pixel(hex_col, hex_row);
x = pos.x;
y = pos.y;

// Register this hill in the terrain grid.
obj_battle_controller.terrain_grid[hex_col][hex_row] = global.TERRAIN_HILL;
//show_debug_message(scr_get_terrain_at(hex_col, hex_row));