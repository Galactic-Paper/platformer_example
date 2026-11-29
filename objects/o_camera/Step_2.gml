time += DELTA_SECONDS;
miniroom = instance_place(x, y, o_miniroom);

trauma = lerp(trauma, 0.0, 1.0 - power(0.0001, DELTA_SECONDS));
var _shake = trauma * trauma * 10.0;

var _center = new vec2(camera_get_view_width(view_camera[0]) * 0.5, camera_get_view_height(view_camera[0]) * 0.5);

var _camera_position = new vec2(x + (o_noise.get_noise_1d(time * 100.0) * _shake) - _center.x, y + (o_noise.get_noise_1d(time * 100.0 + 100) * _shake) - _center.y);

if (instance_exists(follow)) {
    x = follow.x;
    y = follow.y;
}
if (instance_exists(miniroom)) {
    _camera_position.x = clamp(_camera_position.x, miniroom.bbox_left + _center.x, miniroom.bbox_right - _center.x);
    _camera_position.y = clamp(_camera_position.y, miniroom.bbox_top + _center.x, miniroom.bbox_bottom - _center.y);
}

camera_set_view_pos(view_camera[0], _camera_position.x, _camera_position.y);




