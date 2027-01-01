create table items (
    item_id serial primary key,
    item_name varchar(80),
    brand varchar(30),
    price numeric(10, 2),
    added_on date,
    sku varchar(10)
);

insert into items (item_name, brand, price, added_on, sku) values
('samsung galaxy s25', 'samsung', 74999.00, '2025-02-10', 'MB-201'),
('samsung galaxy a55', 'samsung', 28999.00, '2025-04-18', 'MB-102'),
('iphone 16', 'apple', 79900.00, '2024-09-20', 'MB-301'),
('iphone se phone case', 'apple', 12999.00, '2025-06-05', 'AC-215'),
('oneplus 13r', 'oneplus', 42999.00, '2025-01-25', 'MB-120'),
('oneplus nord ce phone', 'oneplus', 24999.00, '2025-08-12', 'MB-224'),
('sony wh-1000xm5', 'sony', 26990.00, '2024-11-03', 'AU-105'),
('sony bravia tv', 'sony', 54990.00, '2025-03-14', 'TV-209'),
('dell inspiron laptop', 'dell', 58990.00, '2025-07-22', 'LP-312'),
('dell wireless mouse', 'dell', 10500.00, '2024-05-19', 'AC-128'),
('samsung smart phone stand', 'samsung', 14999.00, '2025-11-01', 'AC-220'),
('oneplus buds pro', 'oneplus', 11999.00, '2023-12-28', 'AU-240');

select * from items
where brand in ('samsung', 'apple', 'oneplus')
order by item_id;

select * from items
where price between 10000 and 30000
order by item_id;

select * from items
where added_on between date '2025-01-01' and date '2025-12-31'
order by item_id;

select * from items
where item_name ilike '%phone%'
order by item_id;

select * from items
where sku like 'MB%'
order by item_id;

select * from items
where sku like '__-2__'
order by item_id;

select * from items
where brand not in ('samsung', 'apple', 'oneplus')
order by item_id;