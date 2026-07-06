team = "enemy";
unit_type = "rifle";

hex_col = 6;
hex_row = 5;

scr_unit_setup(id);

// Set patrol role AFTER setup so it does not get overwritten.
ai_role = "patrol";

patrol_a_col = 6;
patrol_a_row = 5;

patrol_b_col = 9;
patrol_b_row = 5;

patrol_target = "b";

scr_unit_update_position(id);