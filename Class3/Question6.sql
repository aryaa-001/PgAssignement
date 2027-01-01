create table bill_items (
    item_id serial primary key,
    bill_no int,
    product varchar(50),
    brand varchar(30),
    qty int,
    unit_price numeric(10, 2),
    discount numeric(10, 2),
    bill_date date
);

insert into bill_items (bill_no, product, brand, qty, unit_price, discount, bill_date) values
(1, 'galaxy s25', 'Samsung', 1, 75000.00, 3000.00, '2026-12-02'),
(1, 'usb-c charger', 'Samsung', 2, 1500.00, null, '2026-12-02'),
(1, 'wh-1000xm5', 'Sony', 1, 27000.00, 2000.00, '2026-12-02'),
(2, 'bravia 55 tv', 'Sony', 1, 55000.00, 4000.00, '2026-12-05'),
(2, 'soundbar', 'Sony', 1, 18000.00, null, '2026-12-05'),
(2, 'hdmi cable', 'Sony', 2, 800.00, null, '2026-12-05'),
(3, 'inspiron laptop', 'Dell', 1, 60000.00, 5000.00, '2026-12-09'),
(3, 'wireless mouse', 'Dell', 2, 1200.00, null, '2026-12-09'),
(3, 'laptop bag', 'Dell', 1, 1800.00, 200.00, '2026-12-09'),
(4, 'galaxy a55', 'Samsung', 2, 29000.00, 2500.00, '2026-12-14'),
(4, 'galaxy buds', 'Samsung', 1, 9000.00, null, '2026-12-14'),
(4, '24-inch monitor', 'Dell', 1, 14000.00, 1000.00, '2026-12-14'),
(5, 'wf-1000xm5', 'Sony', 2, 20000.00, 1500.00, '2026-12-20'),
(5, 'keyboard', 'Dell', 2, 2500.00, null, '2026-12-20'),
(5, 'power bank', 'Samsung', 3, 2000.00, 300.00, '2026-12-20');

select sum(qty) as total_quantity
from bill_items;

select sum(qty * unit_price) as total_sales
from bill_items;

select sum(discount) as total_discount
from bill_items;

select sum(qty * unit_price) - sum(discount) as net_sales
from bill_items;

select sum(qty * unit_price) as samsung_sony_sales
from bill_items
where brand in ('Samsung', 'Sony');

select sum(qty * unit_price) as first_10_days_sales
from bill_items
where bill_date between date '2026-12-01' and date '2026-12-10';

select count(*) as item_count, sum(qty) as total_qty
from bill_items
where bill_no = 3;