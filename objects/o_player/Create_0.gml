event_inherited();

insert_component(Velocity2D, {x: 0.0, y: 0.0});
insert_component(Position2D, {x: x, y: y});
insert_component(Shooter, {
    cooldown: 0.1,
    direction: -pi * 0.5,
    object: o_projectile,
    shoot_force: 300,
});
insert_component(Jumper, { jump_force: 450, max_jumps: 1 });
insert_component(Slammer, { required_vertical_velocity: 600 });
insert_component(HorizontalMovement, { movement_speed: 200.0 });
insert_component(Health, { maximum: 1 });

insert_flag(PlayerOwned);
insert_flag(Controlled);
insert_flag(Recoil);


o_camera.follow = self;