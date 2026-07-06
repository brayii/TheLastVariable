function scr_build_reachable_tiles(_unit)
{
    var reachable = {};
    var frontier = [];
	
	var reachable_count = 0;

    var start_col = _unit.hex_col;
    var start_row = _unit.hex_row;

    // Use doubled movement points so roads can cost half.
    // Example: normal tile costs 2, road costs 1.
    var start_mp = scr_unit_get_move_range(_unit) * 2;

    array_push(frontier, {
        col: start_col,
        row: start_row,
        mp: start_mp
    });

    reachable[$ scr_tile_key(start_col, start_row)] = start_mp;
	
	reachable_count++;

    var dirs = [
        [ 1,  0],
        [ 1, -1],
        [ 0, -1],
        [-1,  0],
        [-1,  1],
        [ 0,  1]
    ];

    while (array_length(frontier) > 0)
    {
        var current = frontier[0];
        array_delete(frontier, 0, 1);

        for (var i = 0; i < 6; i++)
        {
            var next_col = current.col + dirs[i][0];
            var next_row = current.row + dirs[i][1];

            if (!scr_hex_is_inside_grid(next_col, next_row))
            {
                continue;
            }

            // Roads are easier to enter and travel along.
            var terrain = scr_get_terrain_at(next_col, next_row);
            var cost = 2;

			/*if (terrain == global.TERRAIN_ROAD)
			{
			    show_debug_message(
			        "Road found at (" +
			        string(next_col) + "," +
			        string(next_row) + ")"
			    );
			}*/

            if (terrain == global.TERRAIN_ROAD)
            {
                cost = 1;
            }

            var next_mp = current.mp - cost;
			
			/*if (terrain == global.TERRAIN_ROAD)
			{
			    show_debug_message(
			        "Road cost test | current mp: " +
			        string(current.mp) +
			        " cost: " +
			        string(cost) +
			        " next mp: " +
			        string(next_mp)
			    );
			}*/

            if (next_mp < 0)
            {
                continue;
            }

            var key = scr_tile_key(next_col, next_row);

            if (!variable_struct_exists(reachable, key) || next_mp > reachable[$ key])
			{
			    if (!variable_struct_exists(reachable, key))
			    {
			        reachable_count++;
			    }

			    reachable[$ key] = next_mp;

			    array_push(frontier, {
			        col: next_col,
			        row: next_row,
			        mp: next_mp
			    });
			}
        }
    }

	//show_debug_message("Reachable tiles: " + string(reachable_count));
    return reachable;
}