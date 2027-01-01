create table books (
    book_id serial primary key,
    title varchar(100),
    author varchar(60),
    subject varchar(30),
    price numeric(8, 2),
    published_on date,
    issued_to varchar(50)
);

insert into books (title, author, subject, price, published_on, issued_to) values
('operating systems', 'abraham silberschatz', 'computer science', 650.00, '2021-05-10', 'aarav sharma'),
('database system concepts', 'henry korth', 'computer science', 580.00, '2019-08-15', null),
('data structures in java', 'robert lafore', 'computer science', 275.00, '2022-01-20', 'priya verma'),
('linear algebra done right', 'sheldon axler', 'mathematics', 420.00, '2018-03-12', null),
('calculus early transcendentals', 'james stewart', 'mathematics', 290.00, '2023-07-01', 'rohan mehta'),
('discrete mathematics', 'kenneth rosen', 'mathematics', 510.00, '2020-06-18', null),
('fundamentals of physics', 'david halliday', 'physics', 260.00, '2021-11-05', 'neha gupta'),
('electrodynamics', 'david griffiths', 'physics', 495.00, '2017-09-22', null),
('digital logic design', 'morris mano', 'electronics', 240.00, '2024-02-14', null),
('microprocessors intro', 'ramesh gaonkar', 'electronics', 350.00, '2020-12-01', 'vikram singh');

select * from books
where subject = 'computer science'
order by book_id;

select title, price from books
where price < 300
order by book_id;

select title, author from books
where published_on > date '2020-01-01'
order by book_id;

select title from books
where subject <> 'mathematics'
order by book_id;

select title from books
where issued_to is null
order by book_id;

select title, issued_to from books
where issued_to is not null
order by book_id;

update books
set issued_to = null
where book_id = 1;

select * from books
where book_id = 1;