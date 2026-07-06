/// @function scr_enemy_try_attack(enemy_unit)
/// @desc Attempts to attack the nearest player unit.
/// Returns true if an attack occurred.

function scr_enemy_try_attack(enemy_unit)
{
    if (!instance_exists(enemy_unit))
    {
        return false;
    }

    var unit_count = instance_number(obj_unit);

    for (var i = 0; i < unit_count; i++)
    {
        var player_unit = instance_find(obj_unit, i);

        // A unit may have been destroyed earlier this turn.
        if (!instance_exists(player_unit))
        {
            continue;
        }

        if (player_unit.team != "player")
        {
            continue;
        }

        var attack_distance = scr_hex_distance(
            enemy_unit.hex_col,
            enemy_unit.hex_row,
            player_unit.hex_col,
            player_unit.hex_row
        );

        if (attack_distance <= enemy_unit.attack_range)
        {
            scr_attack_unit(enemy_unit, player_unit);
            return true;
        }
    }

    // Escort missions: attack the escort target if in range.
    if (obj_battle_controller.mission_type == "escort" &&
        instance_exists(obj_escort_target))
    {
        var escort = instance_find(obj_escort_target, 0);

        var escort_distance = scr_hex_distance(
            enemy_unit.hex_col,
            enemy_unit.hex_row,
            escort.hex_col,
            escort.hex_row
        );

        if (escort_distance <= enemy_unit.attack_range)
        {
            scr_attack_unit(enemy_unit, escort);
            return true;
        }
    }

    return false;
}