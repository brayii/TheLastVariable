/// @function scr_get_objective()
/// @desc Returns the capture objective instance or noone.

function scr_get_objective()
{
    if (!instance_exists(obj_capture_point))
    {
        return noone;
    }

    return instance_find(obj_capture_point, 0);
}