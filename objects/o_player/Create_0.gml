event_inherited();

insert_component(Velocity2D, {x: 0.0, y: 0.0});
insert_component(Position2D, {x: x, y: y});
insert_component(Shooter, {
    cooldown: 1.0,
    direction: -pi * 0.5,
    object: o_projectile,
});
insert_flag(Controlled);



