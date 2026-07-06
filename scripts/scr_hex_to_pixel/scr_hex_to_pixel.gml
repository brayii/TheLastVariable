function scr_hex_to_pixel(_col, _row)
{
    var _hex_w = 64;
    var _hex_h = 56;

    var _x = _col * _hex_w;

    if (_row mod 2 == 1)
    {
        _x += _hex_w * 0.5;
    }

    var _y = _row * (_hex_h * 0.75);

    return {
        x : _x,
        y : _y
    };
}