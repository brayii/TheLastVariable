// Once a menu choice is selected, ignore extra clicks until the room changes or game exits.
if (menu_locked) {
    exit;
}

if (mouse_check_button_pressed(mb_left)) {
    var _mx = mouse_x;
    var _my = mouse_y;

    var _start_clicked =
        _mx >= start_x1 && _mx <= start_x2 &&
        _my >= start_y1 && _my <= start_y2;

    var _quit_clicked =
        _mx >= quit_x1 && _mx <= quit_x2 &&
        _my >= quit_y1 && _my <= quit_y2;

    // Start the flow by entering campaign state, then loading the existing tactical room.
	if (_start_clicked) {
        menu_locked = true;
        show_debug_message("Main Menu selected: Start Campaign");

        if (scr_game_change_state(GameState.Campaign)) {
            scr_game_change_state(GameState.TacticalMission);
            room_goto(rm_battle_test);
        } else {
            menu_locked = false;
        }

        exit;
    }

    if (_quit_clicked) {
        menu_locked = true;
        show_debug_message("Main Menu selected: Quit Game");
        game_end();
        exit;
    }
}