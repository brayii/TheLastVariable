/// @function scr_check_escort_objective()
/// @desc Returns true when the escort target reaches the extraction zone.

function scr_check_escort_objective()
{
    if (!instance_exists(obj_escort_target))
    {
        return false;
    }

    if (!instance_exists(obj_extraction_zone))
    {
        return false;
    }

    var escort = instance_find(obj_escort_target, 0);
    var extraction = instance_find(obj_extraction_zone, 0);

    return escort.hex_col == extraction.hex_col &&
           escort.hex_row == extraction.hex_row;
}