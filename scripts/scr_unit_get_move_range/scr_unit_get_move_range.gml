function scr_unit_get_move_range(_unit)
{
    var _range = _unit.move_range;

    if (scr_get_terrain_at(_unit.hex_col, _unit.hex_row) == global.TERRAIN_ROAD)
    {
        _range += 1;
    }

    return _range;
}