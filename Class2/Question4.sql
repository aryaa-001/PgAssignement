create table members (
    member_id serial primary key,
    member_name varchar(50) not null,
    mobile varchar(15) not null,
    email varchar(100),
    address varchar(150),
    join_date date not null
);

create table books (
    book_id serial primary key,
    title varchar(100),
    author varchar(60),
    edition varchar(20),
    price numeric(8, 2)
);

alter table books
alter column title set not null,
alter column author set not null,
alter column price set not null;

select table_name, column_name, is_nullable
from information_schema.columns
where table_name in ('members', 'books')
order by table_name, ordinal_position;