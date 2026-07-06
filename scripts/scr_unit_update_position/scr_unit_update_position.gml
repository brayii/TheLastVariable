function scr_unit_update_position(_unit)
{
    var _pos = scr_hex_to_pixel(
        _unit.hex_col,
        _unit.hex_row
    );

    _unit.x = _pos.x;
    _unit.y = _pos.y;
}