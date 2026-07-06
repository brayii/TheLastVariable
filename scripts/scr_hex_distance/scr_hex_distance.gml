/// @function scr_hex_distance(col1, row1, col2, row2)
/// @desc Returns true hex distance for odd-r offset coordinates.

function scr_hex_distance(col1, row1, col2, row2)
{
    var cube_x1 = col1 - ((row1 - (row1 & 1)) div 2);
    var cube_z1 = row1;
    var cube_y1 = -cube_x1 - cube_z1;

    var cube_x2 = col2 - ((row2 - (row2 & 1)) div 2);
    var cube_z2 = row2;
    var cube_y2 = -cube_x2 - cube_z2;

    var distance = (
        abs(cube_x1 - cube_x2) +
        abs(cube_y1 - cube_y2) +
        abs(cube_z1 - cube_z2)
    ) div 2;

    return distance;
}