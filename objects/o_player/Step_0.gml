event_inherited();

var _input = keyboard_get_input_vector(ord("A"), ord("D"), ord("W"), ord("S"));

velocity.x = _input.x * movement_speed;

if (keyboard_check_pressed(vk_space)) {
    velocity.y = -jump_force;
}
