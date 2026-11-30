time += DELTA_SECONDS;
miniroom = instance_place(x, y, o_miniroom);

trauma = lerp(trauma, 0.0, 1.0 - power(0.0001, DELTA_SECONDS));
var _shake = trauma * trauma * 10.0;

var _view_size = new vec2(camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]));


if (instance_exists(follow)) {
    x = follow.x;
    y = follow.y;
}
var _camera_position = new vec2(x - _view_size.x * 0.5, y - _view_size.y * 0.5);

if (instance_exists(miniroom)) {
    _camera_position.x = clamp(_camera_position.x, miniroom.bbox_left, miniroom.bbox_right - _view_size.x);
    _camera_position.y = clamp(_camera_position.y, miniroom.bbox_top, miniroom.bbox_bottom - _view_size.y);
}

camera_set_view_pos(view_camera[0], _camera_position.x + (o_noise.get_noise_1d(time * 100.0) * _shake), _camera_position.y + (o_noise.get_noise_1d(time * 100.0 + 100) * _shake));




