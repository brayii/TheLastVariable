hex_col = 5;
hex_row = 5;

patrol_a_col = hex_col;
patrol_a_row = hex_row;
patrol_b_col = hex_col;
patrol_b_row = hex_row;
patrol_target = "b";

scr_unit_update_position(id);

selected = false;

team = "player";
unit_name = "Rifle Company";

unit_type = "rifle";

// Configure stats based on unit type.
scr_unit_setup(id);

morale = 100;
readiness = 100;

hex_size = 32;

has_moved = false;

// Enemy intel memory.
// Used by Fog of War to show where enemies were last seen.
last_seen_col = -1;
last_seen_row = -1;
was_visible_to_player = false;