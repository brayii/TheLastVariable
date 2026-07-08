// Only allow player input during active player turns.
if (current_turn != "player" || mission_complete || mission_failed)
{
    exit;
}

// Left click: select nearest controllable unit.
if (mouse_check_button_pressed(mb_left))
{
    // Escort missions allow selecting the escort target.
    if (mission_type == "escort")
    {
        var _escort = instance_nearest(mouse_x, mouse_y, obj_escort_target);

        if (_escort != noone)
        {
            if (point_distance(mouse_x, mouse_y, _escort.x, _escort.y) < 32)
            {
                if (selected_unit != noone)
                {
                    selected_unit.selected = false;
                }

                reachable_tiles = {};

                if (!_escort.has_moved)
                {
                    selected_unit = _escort;
                    selected_unit.selected = true;
                    reachable_tiles = scr_build_reachable_tiles(selected_unit);
                }

                exit;
            }
        }
    }

    // Normal player unit selection.
    var _unit = instance_nearest(mouse_x, mouse_y, obj_unit);

    if (_unit != noone)
    {
        if (point_distance(mouse_x, mouse_y, _unit.x, _unit.y) < 32)
        {
            if (selected_unit != noone)
            {
                selected_unit.selected = false;
            }

            reachable_tiles = {};

            if (!_unit.has_moved && _unit.team == "player")
            {
                selected_unit = _unit;
                selected_unit.selected = true;
                reachable_tiles = scr_build_reachable_tiles(selected_unit);
            }
            else
            {
                selected_unit = noone;
            }
        }
    }
}

// Right click: attack enemy or move selected unit.
if (mouse_check_button_pressed(mb_right))
{
    if (selected_unit != noone)
    {
        // 1) Try attacking an enemy first.
        var _target = instance_nearest(mouse_x, mouse_y, obj_unit);

        if (_target != noone)
        {
            if (_target.team == "enemy" && point_distance(mouse_x, mouse_y, _target.x, _target.y) < 32)
            {
                var _attack_distance = scr_hex_distance(
                    selected_unit.hex_col,
                    selected_unit.hex_row,
                    _target.hex_col,
                    _target.hex_row
                );

                if (_attack_distance <= selected_unit.attack_range)
                {
                    scr_attack_unit(selected_unit, _target);

                    selected_unit.has_moved = true;
                    selected_unit.selected = false;
                    selected_unit = noone;
                    reachable_tiles = {};

                    exit;
                }
            }
        }

        // 2) If no enemy was clicked, try moving.
        var _target_hex = scr_pixel_to_hex(mouse_x, mouse_y);

        if (!scr_hex_is_inside_grid(_target_hex.col, _target_hex.row))
        {
            selected_unit.selected = false;
            selected_unit = noone;
            reachable_tiles = {};
            exit;
        }

        var _blocked = false;
        var _unit_count = instance_number(obj_unit);

        for (var i = 0; i < _unit_count; i++)
        {
            var _unit = instance_find(obj_unit, i);

            if (_unit != selected_unit)
            {
                if (_unit.hex_col == _target_hex.col &&
                    _unit.hex_row == _target_hex.row)
                {
                    _blocked = true;
                    break;
                }
            }
        }

        if (instance_exists(obj_escort_target))
        {
            var _escort_blocker = instance_find(obj_escort_target, 0);

            if (_escort_blocker != selected_unit &&
                _escort_blocker.hex_col == _target_hex.col &&
                _escort_blocker.hex_row == _target_hex.row)
            {
                _blocked = true;
            }
        }

        if (!_blocked && scr_reachable_has(reachable_tiles, _target_hex.col, _target_hex.row))
        {
            selected_unit.hex_col = _target_hex.col;
            selected_unit.hex_row = _target_hex.row;

            scr_unit_update_position(selected_unit);
            selected_unit.has_moved = true;
			
			// Moving changes what the player can currently see.
			scr_update_visibility_grid();
        }

        selected_unit.selected = false;
        selected_unit = noone;
        reachable_tiles = {};
    }
}

// End player turn.
if (keyboard_check_pressed(vk_space))
{
	
    if (current_turn == "player" && !mission_complete && !mission_failed)
    {
		if (scr_check_mission_complete())
		{
		    show_debug_message("Mission complete: " + string(mission_type));

		    mission_index++;

		    if (mission_index >= array_length(mission_list))
		    {
		        mission_complete = true;
		        current_turn = "game_over";
		        show_debug_message("Campaign complete!");
		    }
		    else
		    {
		        mission_type = mission_list[mission_index];

		        selected_unit = noone;
		        reachable_tiles = {};
		        current_turn = "player";

		        show_debug_message("Next mission: " + string(mission_type));
		    }

		    exit;
		}

        if (!mission_complete)
        {
            current_turn = "enemy";
        }
    }
}

if (current_turn == "enemy")
{
    scr_enemy_turn();

    with (obj_unit)
    {
        has_moved = false;
        selected = false;
    }

    if (instance_exists(obj_escort_target))
    {
        with (obj_escort_target)
        {
            has_moved = false;
            selected = false;
        }
    }

	selected_unit = noone;
	reachable_tiles = {};
	current_turn = "player";

	// Recalculate what the player currently knows at the start of their turn.
	scr_update_visibility_grid();
}

// Check for mission failure.
if (!mission_failed)
{
    mission_failed = scr_check_mission_failure();

    if (mission_type == "escort" && scr_check_escort_failure())
    {
        mission_failed = true;
    }
}