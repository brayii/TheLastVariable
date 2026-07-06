function scr_draw_hex(_x, _y, _radius, _outline_color)
{
    var _points = [];

    for (var i = 0; i < 6; i++) {
        var _angle = 60 * i + 30;
        var _px = _x + lengthdir_x(_radius, _angle);
        var _py = _y + lengthdir_y(_radius, _angle);

        array_push(_points, [_px, _py]);
    }

    draw_set_color(_outline_color);

    for (var j = 0; j < 6; j++) {
        var _next = (j + 1) mod 6;

        draw_line(
            _points[j][0],
            _points[j][1],
            _points[_next][0],
            _points[_next][1]
        );
    }
}