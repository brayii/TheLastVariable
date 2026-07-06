function scr_get_move_cost(_col, _row)
{
    var terrain = scr_get_terrain_at(_col, _row);

    switch (terrain)
    {
        // Roads are the fastest route.
        case global.TERRAIN_ROAD:
            return 1;

        // Plains are normal movement.
        case global.TERRAIN_PLAINS:
            return 2;

        // Forests and hills are slower but tactically valuable.
        case global.TERRAIN_FOREST:
        case global.TERRAIN_HILL:
            return 3;

        default:
            return 2;
    }
}