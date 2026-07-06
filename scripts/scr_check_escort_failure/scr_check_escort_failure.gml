/// @function scr_check_escort_failure()
/// @desc Mission fails if escort unit dies.

function scr_check_escort_failure()
{
    return !instance_exists(obj_escort_target);
}