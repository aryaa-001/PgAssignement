create table books (
    book_id int,
    title varchar(100),
    author varchar(50),
    copies smallint
);

alter table books
add column published_year smallint;

alter table books
drop column copies;

alter table books
rename column author to writer;

select column_name, data_type from information_schema.columns where table_name = 'books';

truncate table books;

select count(*) from books;

drop table books;

select * from books;