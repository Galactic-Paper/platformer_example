function Flag() constructor {};

function Component(_data) constructor {}


// --- Misc ---
function Shooter(_data) : Component(_data) constructor {
    cooldown = _data.cooldown;
    
    direction = _data.direction;
    shoot_force = _data.shoot_force;
    
    elapsed = 0.0;
    object = _data.object;
    
    wants_to_shoot = false;
    shot_this_frame = false;
}

function DestroyOnCollision(_data) : Component(_data) constructor {
    collision_against = _data.collision_against;
}

function Lifetime(_data) : Component(_data) constructor {
    maximum = _data.maximum;
    elapsed = 0.0;
}

// --- Moveset ---
function Jumper(_data) : Component(_data) constructor {
    jump_force = _data.jump_force;
    max_jumps = _data.max_jumps;
    
    current_jumps = max_jumps;
    wants_to_jump = false;
    
    cancel_jump = false;
}

function Slammer(_data) : Component(_data) constructor {
    required_vertical_velocity = _data.required_vertical_velocity;
}

function HorizontalMovement(_data) : Component(_data) constructor {
    movement_speed = _data.movement_speed;
    horizontal_movement_ratio = 0.0;
}

function Floating() : Flag() constructor {};
function Recoil() : Flag() constructor {};
function Controlled() : Flag() constructor {};

// --- Damage and Attack ---

function Hazard(_data) : Component(_data) constructor {
	damage = _data.damage;
}

function Health(_data) : Component(_data) constructor {
	maximum = _data.maximum;
	current = maximum;
}

function PlayerOwned() : Flag() constructor {};
function EnemyOwned() : Flag() constructor {};


// --- Vectors ---
function Position2D(_data) : Component(_data) constructor {
    vector = new vec2(_data.x, _data.y);
}

function Velocity2D(_data) : Component(_data) constructor {
    vector = new vec2(_data.x, _data.y);
}


// --- Systems ---
function Spawner(_data) : Component(_data) constructor {
	pool = _data.pool;
	cooldown = _data.cooldown;
	elapsed = 0.0;
	active = true;
}

// --- Ultility ---
function query(_component_types, _with = [], _without = []) {
    var _result = [];
    with (p_entity) {
        var _found_components = [id];
        
        var _failed = !has_all_components(id, _with) or has_any_components(id, _without);
        
        if (!_failed) {
            for (var _component_index = 0; _component_index < array_length(_component_types); _component_index++) {
                var _component_type = _component_types[_component_index];
                var _component_struct = component_map[$ script_get_name(_component_type)]
    
                if (_component_struct != undefined) {
                    array_push(_found_components, _component_struct);
                } else {
                    _failed = true;
                    break;
                }
            }
        }
        
        if (!_failed) {
            array_push(_result, _found_components)
        }
    }
    
    return _result;
}

function has_all_components(_object, _component_types) {
    with (_object) {
        for (var _component_index = 0; _component_index < array_length(_component_types); _component_index++) {
            var _component_type = _component_types[_component_index];
            var _component_struct = component_map[$ script_get_name(_component_type)]
    
            if (_component_struct == undefined) {
                return false;
            }
        }
    }
    return true;
}

function has_any_components(_object, _component_types) {
    with (_object) {
        for (var _component_index = 0; _component_index < array_length(_component_types); _component_index++) {
            var _component_type = _component_types[_component_index];
            var _component_struct = component_map[$ script_get_name(_component_type)]
    
            if (_component_struct != undefined) {
                return true;
            }
        }
    }
    return false;
}

