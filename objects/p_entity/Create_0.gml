component_map = {};
function insert_component(_component_type, _data) {
    component_map[$ script_get_name(_component_type)] = new _component_type(_data);
}

function insert_flag(_component_type) {
    component_map[$ script_get_name(_component_type)] = new _component_type();
}


function get_component(_component_type) {
    return component_map[$ script_get_name(_component_type)];
}

function add_collision_event(_object, _position, _with_velocity = new vec2(0.0, 0.0)) {
    array_push(collision_events, {
        object: _object,
        position: _position,
        velocity: _with_velocity,
    });
} 

collision_events = [];
