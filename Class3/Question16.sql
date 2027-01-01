create table employees (
    id serial primary key,
    name varchar(60) not null,
    salary numeric(10, 2) not null,
    bonus numeric(10, 2),
    dob date not null
);

insert into employees (name, salary, bonus, dob) values
('Aarav Sharma', 65432.40, 5000.00, '1998-04-12'),
('Priya Verma', 72890.60, null, '1995-09-23'),
('Rohan Mehta', 54125.25, 3500.00, '2000-01-15'),
('Neha Gupta', 88410.80, null, '1992-11-08'),
('Vikram Singh', 61000.00, 4000.00, '1997-06-30');

select lower(name), left(name, 3)
from employees
order by id;

select name, round(salary * 1.10)
from employees
order by id;

select name, coalesce(bonus, 0)
from employees
order by id;

select name,
       extract(year from dob)::int,
       extract(year from age(current_date, dob))::int
from employees
order by id;

select max(salary), min(salary)
from employees;