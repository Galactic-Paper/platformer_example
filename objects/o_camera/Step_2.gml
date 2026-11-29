time += DELTA_SECONDS;

trauma = lerp(trauma, 0.0, 1.0 - power(0.0001, DELTA_SECONDS));
var _shake = trauma * trauma * 10.0;


camera_set_view_pos(view_camera[0], 
    x + (o_noise.get_noise_1d(time * 100.0) * _shake) - camera_get_view_width(view_camera[0]) * 0.5,
    y + (o_noise.get_noise_1d(time * 100.0 + 100) * _shake) - camera_get_view_height(view_camera[0]) * 0.5
);


if (instance_exists(follow)) {
    x = follow.x;
    y = follow.y;
}


