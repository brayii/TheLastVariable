if (instance_number(obj_game_controller) > 1) {
    show_debug_message("Duplicate obj_game_controller removed.");
    instance_destroy();
    exit;
}

// Terrain objects in rm_battle_test need these globals before their Create Events run.
scr_terrain_constants();

if (instance_number(obj_game_controller) > 1) {
    show_debug_message("Duplicate obj_game_controller removed.");
    instance_destroy();
    exit;
}

// This controller owns only high-level game flow.
// Tactical rules stay inside obj_battle_controller.
persistent = true;

enum GameState {
    MainMenu,
    Campaign,
    TacticalMission,
    FinalOperation,
    Victory,
    CampaignFailure,
    Pause
}

global.game_state = GameState.MainMenu;
global.previous_game_state = GameState.MainMenu;

show_debug_message("Game state initialized: MainMenu");

global.debug_game_flow = false;