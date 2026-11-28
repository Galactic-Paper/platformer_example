component_map = ds_map_create();
function insert_component(_component_type, _data) {
    component_map[$ _component_type] = new _component_type(_data);
}
