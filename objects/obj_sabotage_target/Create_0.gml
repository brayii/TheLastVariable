// Sabotage target position.
// Override these in Instance Creation Code.
hex_col = 10;
hex_row = 6;

// Tracks how long a player unit has stayed on the target.
sabotage_turns = 0;

// Used later for visual feedback.
destroyed = false;

var pos = scr_hex_to_pixel(hex_col, hex_row);
x = pos.x;
y = pos.y;