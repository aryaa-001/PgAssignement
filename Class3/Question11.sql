create table customers (
    customer_id int primary key,
    name varchar(50),
    city varchar(30)
);

create table products (
    product_id int primary key,
    product_name varchar(60),
    price numeric(10, 2)
);

create table order_items (
    item_id int primary key,
    customer_id int references customers(customer_id),
    product_id int references products(product_id),
    qty int
);

insert into customers (customer_id, name, city) values
(1, 'aarav sharma', 'bhopal'),
(2, 'priya verma', 'indore'),
(3, 'rohan mehta', 'gwalior'),
(4, 'neha gupta', 'jabalpur'),
(5, 'vikram singh', 'ujjain'),
(6, 'ananya patel', 'delhi');

insert into products (product_id, product_name, price) values
(101, 'wireless mouse', 799.00),
(102, 'mechanical keyboard', 2999.00),
(103, 'usb-c hub', 1499.00),
(104, 'monitor stand', 1899.00),
(105, 'webcam hd', 2499.00),
(106, 'desk lamp', 1299.00),
(107, 'laptop sleeve', 999.00);

insert into order_items (item_id, customer_id, product_id, qty) values
(1, 1, 101, 2),
(2, 1, 102, 1),
(3, 1, 103, 4),
(4, 2, 101, 1),
(5, 2, 104, 3),
(6, 3, 102, 2),
(7, 3, 105, 5),
(8, 4, 103, 1),
(9, 4, 101, 3),
(10, 1, 104, 1);

select c.customer_id, c.name, oi.product_id, oi.qty
from customers c
left join order_items oi on c.customer_id = oi.customer_id
order by c.customer_id, oi.item_id;

select c.name
from customers c
left join order_items oi on c.customer_id = oi.customer_id
where oi.item_id is null
order by c.name;

select p.product_name
from products p
left join order_items oi on p.product_id = oi.product_id
where oi.item_id is null
order by p.product_name;

select p.product_id, p.product_name, coalesce(sum(oi.qty), 0)
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
order by p.product_id;

select c.customer_id, c.name, count(oi.item_id)
from customers c
left join order_items oi on c.customer_id = oi.customer_id
group by c.customer_id, c.name
order by c.customer_id;

select c.customer_id, c.name, oi.product_id, oi.qty
from customers c
left join order_items oi on c.customer_id = oi.customer_id
where oi.qty > 2
order by c.customer_id, oi.item_id;

select c.customer_id, c.name, oi.product_id, oi.qty
from customers c
left join order_items oi
  on c.customer_id = oi.customer_id
 and oi.qty > 2
order by c.customer_id, oi.item_id;