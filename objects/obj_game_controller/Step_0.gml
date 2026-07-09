if (keyboard_check_pressed(vk_escape)) {
    if (global.game_state == GameState.Pause) {
        scr_game_change_state(global.previous_game_state);
        exit;
    }

    var _can_pause =
        global.game_state == GameState.Campaign ||
        global.game_state == GameState.TacticalMission ||
        global.game_state == GameState.FinalOperation;

    if (_can_pause) {
        global.previous_game_state = global.game_state;
        scr_game_change_state(GameState.Pause);
    } else {
        show_debug_message("Pause ignored in state: " + string(global.game_state));
    }
}

if (global.debug_game_flow) {
    if (keyboard_check_pressed(ord("C"))) {
        scr_game_change_state(GameState.Campaign);
    }

    if (keyboard_check_pressed(ord("T"))) {
        scr_game_change_state(GameState.TacticalMission);
    }

    if (keyboard_check_pressed(ord("B"))) {
        scr_game_change_state(GameState.Campaign);
    }

    if (keyboard_check_pressed(ord("F"))) {
        scr_game_change_state(GameState.FinalOperation);
    }

    if (keyboard_check_pressed(ord("V"))) {
        scr_game_change_state(GameState.Victory);
    }

    if (keyboard_check_pressed(ord("L"))) {
        scr_game_change_state(GameState.CampaignFailure);
    }
}