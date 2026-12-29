create table products (
    id int primary key,
    name varchar(100) not null,
    stock int check (stock >= 0)
);

create table order_items (
    id int primary key,
    product_id int not null,
    qty int not null
);

insert into products (id, name, stock) values
(1, 'mouse', 10),
(2, 'keyboard', 5),
(3, 'monitor', 3);


begin;

-- atomicity: product 1 order and stock update are grouped in one transaction
insert into order_items (id, product_id, qty) values (1, 1, 2);
update products set stock = stock - 2 where id = 1;

-- atomicity (partial rollback): savepoint lets us undo only the bad item without losing product 1
savepoint sp1;

-- consistency: ordering 10 keyboards when stock is 5 violates check (stock >= 0)
insert into order_items (id, product_id, qty) values (2, 2, 10);
update products set stock = stock - 10 where id = 2;

-- running another statement after an error shows: "current transaction is aborted"
select * from products;

-- atomicity: rollback to sp1 undoes product 2's failed changes while keeping product 1's changes
rollback to sp1;

-- durability: commit permanently saves only product 1's order and updated stock (8)
-- isolation: other sessions only see these changes after commit completes
commit;

-- verify final saved state
select * from products order by id;
select * from order_items order by id;