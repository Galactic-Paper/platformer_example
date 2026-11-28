global.game_gravity = new vec2(0.0, 900.0); 


function vec2(_x, _y) constructor {
	x = _x;
	y = _y;
	
	static add = function(_vec2) {
		return new vec2(x + _vec2.x, y + _vec2.y);	
	}
	
	static multiply_by_scalar = function(_scalar) {
		return new vec2(x * _scalar, y * _scalar);
	}
	
	static apply_to_object = function(_object) {
		_object.x = x;
		_object.y = y;
	}
	
	static length = function() {
		return sqrt(x * x + y * y);
	}
	
	static normalized = function() {
		var _length = length();
		if (_length == 0.0) {
			return new vec2(0.0, 0.0);
		}
		return new vec2(x / _length, y / _length);
	}
}

function keyboard_get_input_vector(_negative_x, _positive_x, _negative_y, _positive_y) {
	return new vec2(keyboard_check(_positive_x) - keyboard_check(_negative_x), keyboard_check(_positive_y) - keyboard_check(_negative_y));
}

