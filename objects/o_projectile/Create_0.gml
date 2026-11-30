event_inherited();

insert_component(Velocity2D, {x: 0.0, y: -300.0});
insert_component(Position2D, {x: x, y: y});
insert_component(DestroyOnCollision, { collision_against: p_collider });
insert_component(Lifetime, { maximum: 1.0 });
insert_component(Hazard, { damage: 1 });

insert_flag(Floating);