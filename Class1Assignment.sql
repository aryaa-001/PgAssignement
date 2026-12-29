--Class1_Q1
create table products (
    product_id int primary key,
    brand varchar(50) not null,
    model_name varchar(100) not null,
    price numeric(10, 2) not null,
    stock_quantity int not null
);

create table customers (
    customer_id int primary key,
    name varchar(100) not null,
    phone varchar(15) unique not null,
    city varchar(50)
);

create table sales (
    sale_id int primary key,
    product_id int not null,
    customer_id int not null,
    sale_date date not null
);

select table_name from information_schema.tables where table_schema = 'public';