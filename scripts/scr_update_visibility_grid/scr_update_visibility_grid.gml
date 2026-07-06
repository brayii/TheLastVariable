/// @function scr_update_visibility_grid()
/// @desc Updates battlefield knowledge.
/// 0 = Unknown, 1 = Known, 2 = Visible

function scr_update_visibility_grid()
{
    // Old visible tiles become known.
    for (var col = 0; col < obj_battle_controller.hex_cols; col++)
    {
        for (var row = 0; row < obj_battle_controller.hex_rows; row++)
        {
            if (obj_battle_controller.visibility_grid[col][row] == 2)
            {
                obj_battle_controller.visibility_grid[col][row] = 1;
            }
        }
    }

    // Player units reveal tiles around them.
    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var unit = instance_find(obj_unit, i);

        if (!instance_exists(unit) || unit.team != "player")
        {
            continue;
        }

        var vision = unit.vision_range;
        var terrain = scr_get_terrain_at(unit.hex_col, unit.hex_row);

        if (terrain == global.TERRAIN_HILL)
        {
            vision += 2;
        }
        else if (terrain == global.TERRAIN_FOREST)
        {
            vision -= 1;
        }

        vision = max(1, vision);

        for (var col = 0; col < obj_battle_controller.hex_cols; col++)
        {
            for (var row = 0; row < obj_battle_controller.hex_rows; row++)
            {
                var distance = scr_hex_distance(
                    unit.hex_col,
                    unit.hex_row,
                    col,
                    row
                );

                if (distance <= vision)
                {
                    obj_battle_controller.visibility_grid[col][row] = 2;
                }
            }
        }
    }

    // Update enemy last-known-position memory.
    for (var e = 0; e < unit_count; e++)
    {
        var enemy = instance_find(obj_unit, e);

        if (!instance_exists(enemy) || enemy.team != "enemy")
        {
            continue;
        }

        var enemy_visible = (
            obj_battle_controller.visibility_grid[enemy.hex_col][enemy.hex_row] == 2
        );

        if (enemy_visible)
        {
            enemy.last_seen_col = enemy.hex_col;
            enemy.last_seen_row = enemy.hex_row;
        }

        enemy.was_visible_to_player = enemy_visible;
    }
}