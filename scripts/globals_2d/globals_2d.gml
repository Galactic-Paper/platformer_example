global.game_gravity = new vec2(0.0, 9.0); 


function vec2(_x, _y) constructor {
	x = _x;
	y = _y;
	
	static add = function(_vec2) {
		return new vec2(x + _vec2.x, y + _vec2);	
	}
	
	static apply_to_object = function(_object) {
		_object.x = x;
		_object.y = y;
	}
}