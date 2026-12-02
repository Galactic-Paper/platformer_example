
if (keyboard_check_pressed(ord("R"))) {
    room_restart();
    return;
}



// May be useful for all queries:
var _damageable_enemies = query([Health], [EnemyOwned]);
var _damageable_players = query([Health], [PlayerOwned]);

// Player made hazards to damage enemies
var _player_hazard_query = query([Hazard], [PlayerOwned]);
for (var _player_hazard_index = 0; _player_hazard_index < array_length(_player_hazard_query); _player_hazard_index++) {
    var _entity = _player_hazard_query[_player_hazard_index];
    
    var _object = _entity[0];
    var _hazard = _entity[1];
    
    for (var _enemy_index = 0; _enemy_index < array_length(_damageable_enemies); _enemy_index++) {
        var _enemy_object = _damageable_enemies[_enemy_index][0];
        
        with (_object) {
            if (place_meeting(x, y, _enemy_object)) {
                instance_destroy(_enemy_object);
            }
        }
    } 
}

// Enemy made hazards to damage the player
var _enemy_hazard_query = query([Hazard], [EnemyOwned]);
for (var _enemy_hazard_index = 0; _enemy_hazard_index < array_length(_enemy_hazard_query); _enemy_hazard_index++) {
    var _entity = _enemy_hazard_query[_enemy_hazard_index];
    
    var _object = _entity[0];
    var _hazard = _entity[1];
    
    for (var _player_index = 0; _player_index < array_length(_damageable_players); _player_index++) {
        var _player_object = _damageable_players[_player_index][0];
        
        with (_object) {
            if (place_meeting(x, y, _player_object)) {
                instance_destroy(_player_object);
            }
        }
    } 
}

// ---- Input ----
var _controlled_query = query([Shooter, Jumper, HorizontalMovement], [Controlled]);
array_foreach(_controlled_query, function(_entity) {
    var _shooter = _entity[1];
    var _jumper = _entity[2];
    var _horizontal_movement = _entity[3];
    
    var _input = keyboard_get_input_vector(ord("A"), ord("D"), ord("W"), ord("S"));
    
    _horizontal_movement.horizontal_movement_ratio = _input.x;
    
    _jumper.wants_to_jump = keyboard_check_pressed(vk_space);
    _jumper.cancel_jump = !keyboard_check(vk_space);
    
    _shooter.wants_to_shoot = keyboard_check(ord("W")) or keyboard_check(ord("S"));
    
    if (_shooter.wants_to_shoot) {
        _shooter.direction = lerp(_shooter.direction, -pi * 0.5 + _input.x - pi * max(_input.y, 0.0), 1.0 - power(0.0001, DELTA_SECONDS));
    }
});

var _jumper_query = query([Jumper, Velocity2D]);
array_foreach(_jumper_query, function(_entity) {
    var _jumper = _entity[1];
    var _velocity = _entity[2];
    
    with (_entity[0]) {
        if (place_meeting(x, y + 1, p_collider)) {
            _jumper.current_jumps = _jumper.max_jumps;
        }
    }
    
    if (_jumper.wants_to_jump and _jumper.current_jumps > 0) {
        _jumper.current_jumps -= 1;
        _velocity.vector.y = -_jumper.jump_force;
    } else if (_jumper.cancel_jump) {
        _velocity.vector.y = max(_velocity.vector.y, -200);
    }
    
});


var _horizontal_movement_query = query([HorizontalMovement, Velocity2D]);
array_foreach(_horizontal_movement_query, function(_entity) {
    var _horizontal_movement = _entity[1];
    var _velocity = _entity[2];
    
    var _grounded = true;
    // with (_entity[0]) {
    //     _grounded = place_meeting(x, y + 1, p_collider)
    // }
    
    _velocity.vector.x = lerp(_velocity.vector.x, (_grounded ? _horizontal_movement.horizontal_movement_ratio : 0.0) * _horizontal_movement.movement_speed, 1.0 - power(0.00001, DELTA_SECONDS));
});

var _shooter_query = query([Shooter, Position2D]);
array_foreach(_shooter_query, function(_entity) {
    var _instance = _entity[0];
    var _shooter = _entity[1];
    var _position = _entity[2];
    
    _shooter.shot_this_frame = false;
    
    _shooter.elapsed += DELTA_SECONDS;
    if (_shooter.wants_to_shoot and _shooter.elapsed >= _shooter.cooldown) {
        var _projectile = instance_create_depth(_position.vector.x, _position.vector.y - 8, 0, _shooter.object);
        
        if (has_any_components(_instance, [PlayerOwned])) {
            _projectile.insert_flag(PlayerOwned);
        } else {
            _projectile.insert_flag(EnemyOwned);
        }
        
        var _velocity = _projectile.get_component(Velocity2D);
        _velocity.vector.x = cos(_shooter.direction) * _shooter.shoot_force;
        _velocity.vector.y = sin(_shooter.direction) * _shooter.shoot_force;
        
        _shooter.elapsed = 0.0;
        
        _shooter.shot_this_frame = true;
    }
});

var _recoil_query = query([Shooter, Velocity2D], [Recoil]);
array_foreach(_recoil_query, function(_entity) {
    var _shooter = _entity[1];
    var _velocity = _entity[2];
    
    if (_shooter.shot_this_frame) {
        var _recoil_vector = new vec2(-cos(_shooter.direction) * _shooter.shoot_force, -sin(_shooter.direction) * _shooter.shoot_force);
        
        _velocity.vector = _velocity.vector.add(_recoil_vector.multiply_by_scalar(0.5));
    }
});

var _lifetime_query = query([Lifetime]);
array_foreach(_lifetime_query, function(_entity) {
    var _lifetime = _entity[1];
    
    _lifetime.elapsed += DELTA_SECONDS;
    if (_lifetime.elapsed < _lifetime.maximum) { return; }
    instance_destroy(_entity[0]);
});


// ---- Systems ----
var _spawner_query = query([Spawner, Position2D]);
array_foreach(_spawner_query, function(_entity) {
    var _spawner = _entity[1];
    var _position = _entity[2];
    
    if (!_spawner.active) return;
    
    _spawner.elapsed += DELTA_SECONDS;
    if (_spawner.elapsed < _spawner.cooldown) return;
    
    _spawner.elapsed -= _spawner.cooldown;
    var _object = array_pick_random(_spawner.pool);
    instance_create_depth(_position.vector.x, _position.vector.y, 0, _object);
});

// ---- Apply gravity ----
var _velocity_query = query([Velocity2D], [], [Floating]);
array_foreach(_velocity_query, function(_entity) {
    var _velocity_vector = _entity[1].vector;
    
    _entity[1].vector = _velocity_vector.add(global.game_gravity.multiply_by_scalar(DELTA_SECONDS));
});


// ---- Apply velocity ----
var _position_and_velocity_query = query([Position2D, Velocity2D]);
array_foreach(_position_and_velocity_query, function(_entity) {
    var _object = _entity[0];
    var _position_vector = _entity[1].vector;
    var _velocity_vector = _entity[2].vector;
    
    with (_object) {
        var _collided = false;
        var previous_velocity = variable_clone(_velocity_vector);
        
        if (place_meeting(_position_vector.x, _position_vector.y + _velocity_vector.y * DELTA_SECONDS, p_collider)) {
            while (!place_meeting(_position_vector.x, _position_vector.y + sign(_velocity_vector.y), p_collider)) {
                _position_vector.y += sign(_velocity_vector.y);
            }
            
            _velocity_vector.y = 0.0;
            _collided = true;
        }
        
        if (place_meeting(_position_vector.x + _velocity_vector.x * DELTA_SECONDS, _position_vector.y, p_collider)) {
            while (!place_meeting(_position_vector.x + sign(_velocity_vector.x), _position_vector.y, p_collider)) {
                _position_vector.x += sign(_velocity_vector.x);
            }
            
            _velocity_vector.x = 0.0;
            _collided = true;
        }
        
        if (_collided) {
            array_push(_object.collision_events, {
                object: p_collider,
                position: new vec2(x, y),
                velocity: previous_velocity,
            });
        }
    }
    
    _entity[1].vector = _position_vector.add(_velocity_vector.multiply_by_scalar(DELTA_SECONDS));
});

var _slammer_query = query([Slammer, Position2D]);
array_foreach(_slammer_query, function(_entity) {
    var _object = _entity[0];
    var _slammer = _entity[1];
    var _position = _entity[2];
    
    with (_object) {
        for (var _event_index = 0; _event_index < array_length(collision_events); _event_index++) {
            var _event = collision_events[_event_index];
            
            if (_event.velocity.y > _slammer.required_vertical_velocity) {
                instance_create_depth(_position.vector.x, _position.vector.y, -1, o_slam);
                o_camera.shake(1.0);
            }
        }
    }
});

// --- Destroy on Collision ---
var _destroy_on_collision_query = query([DestroyOnCollision]);
array_foreach(_destroy_on_collision_query, function(_entity) {
    var _object = _entity[0];
    var _destroy_on_collision = _entity[1];
    
    with (_object) {
        for (var _event_index = 0; _event_index < array_length(collision_events); _event_index++) {
            var _event = collision_events[_event_index];
            
            if (_event.object == _destroy_on_collision.collision_against) {
                instance_destroy();
                return;
            }
        }
        
        if (place_meeting(x, y, _destroy_on_collision.collision_against)) {
            instance_destroy();
        }
    }
});

// ---- Apply positions ----
var _position_query = query([Position2D]);
array_foreach(_position_query, function(_entity) {
    var _object = _entity[0];
    
    with (_object) {
        x = _entity[1].vector.x;
        y = _entity[1].vector.y;
    }
});















