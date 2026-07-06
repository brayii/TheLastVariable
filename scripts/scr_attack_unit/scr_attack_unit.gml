/// @function scr_attack_unit(attacker, defender)
/// @desc Applies fixed damage safely.
/// Destroyed units are removed after damage reaches 0.

function scr_attack_unit(attacker, defender)
{
    // Safety check: do nothing if either unit no longer exists.
    if (!instance_exists(attacker) || !instance_exists(defender))
    {
        return;
    }

    var damage = 25;

    defender.strength -= damage;

    attacker.has_moved = true;

    // Destroy only after all combat values are updated.
    if (defender.strength <= 0)
    {
        with (defender)
        {
            instance_destroy();
        }
    }
}