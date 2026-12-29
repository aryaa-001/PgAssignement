create table restaurants (
    restaurant_id int primary key,
    restaurant_name varchar(50),
    city varchar(30)
);

create table delivery_agents (
    agent_id int primary key,
    agent_name varchar(50),
    phone varchar(15)
);

create table deliveries (
    delivery_id int primary key,
    restaurant_id int,
    agent_id int,
    delivery_date date,
    constraint fk_deliveries_restaurant
        foreign key (restaurant_id)
        references restaurants (restaurant_id)
        on delete cascade,
    constraint fk_deliveries_agent
        foreign key (agent_id)
        references delivery_agents (agent_id)
);

create table ratings (
    rating_id int primary key,
    restaurant_id int,
    stars int
);

alter table ratings
add constraint fk_ratings_restaurant
    foreign key (restaurant_id)
    references restaurants (restaurant_id);

select conrelid::regclass as table_name, conname, contype
from pg_constraint
where conrelid in ('deliveries'::regclass, 'ratings'::regclass, 'restaurants'::regclass)
order by table_name, conname;