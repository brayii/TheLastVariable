function scr_game_change_state(_next_state) {
    var _current_state = global.game_state;
    var _allowed = false;

    switch (_current_state) {
        case GameState.MainMenu:
            _allowed = (_next_state == GameState.Campaign);
            break;

        case GameState.Campaign:
            _allowed = (
                _next_state == GameState.TacticalMission ||
                _next_state == GameState.FinalOperation ||
                _next_state == GameState.MainMenu ||
                _next_state == GameState.Pause
            );
            break;

        case GameState.TacticalMission:
            _allowed = (
                _next_state == GameState.Campaign ||
                _next_state == GameState.CampaignFailure ||
                _next_state == GameState.Pause
            );
            break;

        case GameState.FinalOperation:
            _allowed = (
                _next_state == GameState.Victory ||
                _next_state == GameState.CampaignFailure ||
                _next_state == GameState.Pause
            );
            break;

        case GameState.Victory:
        case GameState.CampaignFailure:
            _allowed = (_next_state == GameState.MainMenu);
            break;

        case GameState.Pause:
            _allowed = true;
            break;
    }

    if (!_allowed) {
        show_debug_message("Invalid game state transition blocked: "
            + string(_current_state) + " -> " + string(_next_state));
        return false;
    }

    global.previous_game_state = _current_state;
    global.game_state = _next_state;

    show_debug_message("Game state changed: "
        + string(_current_state) + " -> " + string(_next_state));

    return true;
}