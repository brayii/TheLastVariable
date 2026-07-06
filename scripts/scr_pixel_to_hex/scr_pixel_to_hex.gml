function scr_pixel_to_hex(_x, _y)
{
    var _hex_w = 64;
    var _hex_h = 56;

    var _row = round(_y / (_hex_h * 0.75));

    var _offset_x = 0;
    if (_row mod 2 == 1) {
        _offset_x = _hex_w * 0.5;
    }

    var _col = round((_x - _offset_x) / _hex_w);

    return {
        col : _col,
        row : _row
    };
}