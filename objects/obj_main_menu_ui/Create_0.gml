// Prevent repeated clicks from firing multiple room/state changes.
menu_locked = false;

// Simple button bounds for the main menu.
button_w = 260;
button_h = 56;

start_x1 = room_width  * 0.5 - button_w * 0.5;
start_y1 = 340;
start_x2 = start_x1 + button_w;
start_y2 = start_y1 + button_h;

quit_x1 = start_x1;
quit_y1 = 420;
quit_x2 = quit_x1 + button_w;
quit_y2 = quit_y1 + button_h;