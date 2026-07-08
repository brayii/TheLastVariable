scr_terrain_constants();

hex_cols = 13;
hex_rows = 13;
hex_size = 32;
hex_width = 64;
hex_height = 56;

// Terrain grid stores the terrain type for every hex.
// This keeps terrain as map data instead of relying on object searches.
terrain_grid = array_create(hex_cols);

for (var col = 0; col < hex_cols; col++)
{
    terrain_grid[col] = array_create(hex_rows);

    for (var row = 0; row < hex_rows; row++)
    {
        terrain_grid[col][row] = global.TERRAIN_PLAINS;
    }
}

// Stores the player's knowledge of the battlefield.
// 0 = Unknown
// 1 = Known
// 2 = Visible
visibility_grid = array_create(hex_cols);

for (var col = 0; col < hex_cols; col++)
{
    visibility_grid[col] = array_create(hex_rows);

    for (var row = 0; row < hex_rows; row++)
    {
        visibility_grid[col][row] = 0;
    }
}

//show_debug_message("Road test: " + string(scr_get_terrain_at(3, 8)));
//show_debug_message("hill test: " + string(scr_get_terrain_at(1, 8)));
//show_debug_message("forest test: " + string(scr_get_terrain_at(2, 8)));

selected_unit = noone;
mission_complete = false;
mission_failed = false;
// Current mission type.
// Future mission types:
// capture
// recon
// defense
// escort
// rescue
// sabotage
// Mission flow for v0.1.
// Each completed mission advances to the next one.
mission_index = 0;

mission_list = [
    "recon",
    "capture",
    "sabotage",
    "escort",
    "defense"
];

mission_type = mission_list[mission_index];

// Defense mission progress.
defense_turns_survived = 0;
defense_turn_goal = 3;

current_turn = "player";
reachable_tiles = {};

snap_x = function(_x)
{
	return round(_x/hex_width) * hex_width;
}

snap_y = function(_y)
{
	return round(_y/hex_height) * hex_height;
} 