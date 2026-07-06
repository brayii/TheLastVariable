function scr_reachable_has(_tiles, _col, _row)
{
    var key = scr_tile_key(_col, _row);
    return variable_struct_exists(_tiles, key);
}