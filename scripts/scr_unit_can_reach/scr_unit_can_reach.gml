function scr_unit_can_reach(_unit, _target_col, _target_row)
{
    var move_points = scr_unit_get_move_range(_unit);

    // Simple cost-aware check for now.
    // This is the bridge step before full flood-fill.
    var distance = scr_hex_distance(
        _unit.hex_col,
        _unit.hex_row,
        _target_col,
        _target_row
    );

    var terrain_cost = scr_get_move_cost(_unit, _target_col, _target_row);

    return distance * terrain_cost <= move_points;
}