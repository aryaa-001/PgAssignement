create table reviews (
    review_id serial primary key,
    product varchar(50),
    brand varchar(30),
    rating numeric(2, 1) check (rating between 1 and 5),
    price_paid numeric(10, 2)
);

insert into reviews (product, brand, rating, price_paid) values
('galaxy s25', 'Samsung', 4.5, 74999.00),
('galaxy s25', 'Samsung', 5.0, 73500.00),
('galaxy s25', 'Samsung', 4.0, 74999.00),
('galaxy s25', 'Samsung', null, 72999.00),
('iphone 16', 'Apple', 4.8, 79900.00),
('iphone 16', 'Apple', 4.2, 78900.00),
('iphone 16', 'Apple', 5.0, 79900.00),
('iphone 16', 'Apple', null, 77900.00),
('wh-1000xm5', 'Sony', 4.6, 26990.00),
('wh-1000xm5', 'Sony', 4.4, 25990.00),
('wh-1000xm5', 'Sony', 3.8, 26990.00),
('wh-1000xm5', 'Sony', null, 24990.00),
('inspiron 15', 'Dell', 4.1, 58990.00),
('inspiron 15', 'Dell', 3.9, 57990.00),
('inspiron 15', 'Dell', 4.3, 58990.00),
('inspiron 15', 'Dell', 4.0, 56990.00);

select avg(rating) as avg_rating
from reviews;

select avg(rating) 
from reviews
where product = 'galaxy s25';

select avg(price_paid) 
from reviews
where brand in ('Samsung', 'Apple');

select count(*) as total_reviews,
       count(rating) as ratings_given,
       avg(rating) as avg_rating
from reviews;

select sum(rating) / count(rating) ,
       avg(rating) as avg_rating
from reviews;

select sum(rating) / count(*) ,
       avg(rating) as avg_rating
from reviews;