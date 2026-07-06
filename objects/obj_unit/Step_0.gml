switch(unit_type)
{
    case "rifle":
        move_range = 3;
        attack_range = 2;
        vision_range = 3;
    break;

    case "armor":
        move_range = 4;
        attack_range = 2;
        vision_range = 4;
    break;

    case "recon":
        move_range = 5;
        attack_range = 1;
        vision_range = 5;
    break;

    case "weapons":
        move_range = 2;
        attack_range = 4;
        vision_range = 3;
    break;
}

// Road bonus if this unit starts on a road.
if (scr_get_terrain_at(hex_col, hex_row) == global.TERRAIN_ROAD)
{
    move_range += 1;
}