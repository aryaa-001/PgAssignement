create table menu (
    item_id serial primary key,
    item_name varchar(50) not null unique,
    price numeric(6, 2) check (price > 0),
    is_veg boolean default true
);

create table orders (
    order_id serial primary key,
    item_id int references menu(item_id),
    quantity int default 1 check (quantity > 0),
    customer varchar(50),
    ordered_on date default current_date
);

insert into menu (item_name, price, is_veg) values
('cappuccino', 120.00, default),
('veg sandwich', 90.00, default),
('cold coffee', 110.00, default),
('cheese burger', 150.00, default),
('chicken tikka roll', 180.00, false)
returning item_id, item_name;

insert into orders (item_id, quantity, customer) values
(1, 2, 'rahul'),
(2, default, 'priya'),
(3, 1, null),
(5, default, null);

select * from menu order by item_id;
select * from orders order by order_id;

insert into menu (item_name, price) values ('cappuccino', 130.00);

insert into menu (item_name, price) values ('iced tea', -20.00);

insert into orders (item_id, quantity, customer) values (99, 1, 'amit');