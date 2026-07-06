/// @function scr_hex_is_occupied(col, row, ignore_unit)
/// @desc Returns true if another unit-like object is already on this hex.

function scr_hex_is_occupied(col, row, ignore_unit)
{
    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit) || unit == ignore_unit)
        {
            continue;
        }

        if (unit.hex_col == col && unit.hex_row == row)
        {
            return true;
        }
    }

    if (instance_exists(obj_escort_target))
    {
        var escort = instance_find(obj_escort_target, 0);

        if (escort != ignore_unit &&
            escort.hex_col == col &&
            escort.hex_row == row)
        {
            return true;
        }
    }

    return false;
}