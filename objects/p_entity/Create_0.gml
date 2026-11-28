component_map = ds_map_create();

position = new vec2(x, y);
velocity = new vec2(0.0, 0.0);

function insert_component(_component_type, _data) {
    component_map[$ _component_type] = new _component_type(_data);
}


