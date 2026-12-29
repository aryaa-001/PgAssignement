create table employees (
    emp_id serial primary key,
    first_name varchar(30),
    last_name varchar(30),
    department varchar(30),
    city varchar(30),
    monthly_salary numeric(10, 2)
);

insert into employees (first_name, last_name, department, city, monthly_salary) values
('aarav', 'sharma', 'engineering', 'bengaluru', 85000.00),
('priya', 'verma', 'engineering', 'bengaluru', 92000.00),
('rohan', 'mehta', 'engineering', 'pune', 78000.00),
('neha', 'gupta', 'hr', 'pune', 55000.00),
('vikram', 'singh', 'hr', 'delhi', 60000.00),
('ananya', 'patel', 'sales', 'delhi', 64000.00),
('kiran', 'rao', 'sales', 'bengaluru', 70000.00),
('pooja', 'nair', 'sales', 'pune', 68000.00);

select * from employees order by emp_id;

SELECT CONCAT_WS(' ', first_name, last_name) AS full_name, department
FROM employees
ORDER BY emp_id;

select CONCAT_WS(' ', first_name, last_name) as full_name,
       monthly_salary,
       monthly_salary * 12 as yearly_salary
from employees
order by emp_id;

select distinct department
from employees
order by department;

select distinct department, city
from employees
order by department, city;

select CONCAT_WS(' ', first_name, last_name) as "Employee",
       monthly_salary as "Salary"
from employees
order by emp_id
limit 4;