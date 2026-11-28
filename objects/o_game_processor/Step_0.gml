




// ---- Apply gravity ----
var _velocity_query = query([Velocity2D]);
array_foreach(_velocity_query, function(_entity) {
    var _velocity_vector = _entity[1].vector;
    
    _entity[1].vector = _velocity_vector.add(global.game_gravity.multiply_by_scalar(DELTA_SECONDS));
});


// ---- Apply velocity ----
var _position_and_velocity_query = query([Position2D, Velocity2D]);
array_foreach(_position_and_velocity_query, function(_entity) {
    var _object = _entity[0];
    var _position_vector = _entity[1].vector;
    var _velocity_vector = _entity[2].vector;
    
    with (_object) {
        if (place_meeting(_position_vector.x, _position_vector.y + _velocity_vector.y * DELTA_SECONDS, p_collider)) {
            while (!place_meeting(_position_vector.x, _position_vector.y + sign(_velocity_vector.y), p_collider)) {
                _position_vector.y += sign(_velocity_vector.y);
            }
            
            _velocity_vector.y = 0.0;
        }
    }
    
    _entity[1].vector = _position_vector.add(_velocity_vector.multiply_by_scalar(DELTA_SECONDS));
});


// ---- Apply positions ----
var _position_query = query([Position2D]);
array_foreach(_position_query, function(_entity) {
    var _object = _entity[0];
    
    with (_object) {
        x = _entity[1].vector.x;
        y = _entity[1].vector.y;
    }
});

