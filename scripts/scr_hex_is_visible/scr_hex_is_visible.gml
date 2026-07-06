/// @function scr_hex_is_visible(col, row)
/// @desc Returns true if any player unit can see the hex.

function scr_hex_is_visible(col, row)
{
    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit))
        {
            continue;
        }

        // Only player units reveal fog.
        if (unit.team != "player")
        {
            continue;
        }

        var vision = unit.vision_range;

        var terrain = scr_get_terrain_at(
            unit.hex_col,
            unit.hex_row
        );

        if (terrain == global.TERRAIN_HILL)
        {
            vision += 2;
        }
        else if (terrain == global.TERRAIN_FOREST)
        {
            vision -= 1;
        }

        vision = max(1, vision);

        // TEMP DEBUG: remove after test.
        /*show_debug_message(
            string(unit.unit_type) +
            " at " + string(unit.hex_col) + "," + string(unit.hex_row) +
            " terrain: " + string(terrain) +
            " vision: " + string(vision)
        */

        var distance = scr_hex_distance(
            unit.hex_col,
            unit.hex_row,
            col,
            row
        );

        if (distance <= vision)
        {
            return true;
        }
    }

    return false;
}