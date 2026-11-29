// TODO: Thinking about it


function Component(_data) constructor {
    
}


// --- Misc ---
function Shooter(_data) : Component(_data) constructor {
    cooldown = _data.cooldown;
    direction = _data.direction;
    elapsed = 0.0;
    object = _data.object;
        
    static shoot = function(_x, _y) {
        instance_create_depth(_x, _y, 0, object);
    }
}

function Jumper(_data) : Component(_data) constructor {
    max_jumps = _data.max_jumps;
    current_jumps = max_jumps;
}

function DestroyOnCollision(_data) : Component(_data) constructor {
    
}


// --- Flags ---
function Flag() constructor {}
function Controlled() : Flag() constructor {}
function Floating() : Flag() constructor {}

// --- Vectors ---
function Position2D(_data) : Component(_data) constructor {
    vector = new vec2(_data.x, _data.y);
}

function Velocity2D(_data) : Component(_data) constructor {
    vector = new vec2(_data.x, _data.y);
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

