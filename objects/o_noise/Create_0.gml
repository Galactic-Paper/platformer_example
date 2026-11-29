
sample_array = array_create(sprite_get_width(s_noise));

// TODO: There has be a better method to do this...
var _surface = surface_create(sprite_get_width(s_noise), sprite_get_height(s_noise));
surface_set_target(_surface);
draw_sprite(s_noise, 0, 0, 0);
surface_reset_target();

for (var _texture_x = 0; _texture_x < sprite_get_width(s_noise); _texture_x++) {
    sample_array[_texture_x] = color_get_red(surface_getpixel(_surface, _texture_x, 0)) / 255.0;
}

surface_free(_surface);


function get_noise_1d(_position) {
    _position = abs(_position);
    _position = _position % (array_length(sample_array) - 1);
    return sample_array[_position];
}
