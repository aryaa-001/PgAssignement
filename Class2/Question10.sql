create table carts (
    cart_id int primary key,
    customer varchar(50) not null,
    created_on date default current_date
);

create table cart_items (
    item_id serial primary key,
    cart_id int,
    product varchar(50),
    qty int,
    constraint fk_cart_items_cart
        foreign key (cart_id)
        references carts (cart_id)
        on delete cascade
);

insert into carts (cart_id, customer) values
(1, 'aarav'),
(2, 'priya'),
(3, 'rohan');

insert into cart_items (cart_id, product, qty) values
(1, 'mouse', 1),
(1, 'keyboard', 1),
(1, 'mousepad', 2),
(2, 'headphones', 1),
(2, 'usb cable', 3),
(2, 'webcam', 1),
(3, 'monitor', 1),
(3, 'hdmi cable', 2);

delete from cart_items
where item_id = 1
returning *;

delete from carts
where cart_id = 2
returning *;

select * from cart_items order by item_id;

delete from carts
where cart_id = 999
returning *;