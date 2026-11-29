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

collision_events = [];
