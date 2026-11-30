event_inherited();

insert_flag(EnemyOwned);

insert_component(Health, { maximum: 1 });
insert_component(Hazard, { damage: 1 });
insert_component(Velocity2D, {x: 0.0, y: 0.0});
insert_component(Position2D, {x: x, y: y});


