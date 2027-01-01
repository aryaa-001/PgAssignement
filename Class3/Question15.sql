create table appraisals (
    emp_id serial primary key,
    name varchar(40),
    department varchar(20),
    rating int check (rating between 1 and 5),
    salary numeric(10, 2)
);

insert into appraisals (name, department, rating, salary) values
('aarav sharma', 'IT', 5, 85000.00),
('priya verma', 'IT', 4, 78000.00),
('rohan mehta', 'IT', 3, 72000.00),
('neha gupta', 'IT', 2, 65000.00),
('vikram singh', 'Sales', 5, 70000.00),
('ananya patel', 'Sales', 4, 62000.00),
('kiran rao', 'Sales', 3, 58000.00),
('pooja nair', 'HR', 4, 60000.00),
('siddharth joshi', 'HR', 3, 55000.00),
('meera iyer', 'Finance', 2, 68000.00),
('arjun das', 'Finance', 1, 52000.00);

select name,
       rating,
       case rating
           when 5 then 'Outstanding'
           when 4 then 'Very Good'
           when 3 then 'Good'
           else 'Needs Improvement'
       end as performance_label
from appraisals
order by emp_id;

select name, department, salary
from appraisals
order by case department
             when 'IT' then 1
             when 'Sales' then 2
             else 3
         end,
         salary desc;

select sum(case when rating >= 4 then 1 else 0 end) as rating_4_or_above,
       sum(case when rating < 3 then 1 else 0 end) as rating_below_3
from appraisals;

select case rating
           when 5 then 'Outstanding'
           when 4 then 'Very Good'
           when 3 then 'Good'
           else 'Needs Improvement'
       end as performance_label,
       count(*)
from appraisals
group by case rating
             when 5 then 'Outstanding'
             when 4 then 'Very Good'
             when 3 then 'Good'
             else 'Needs Improvement'
         end
order by count(*) desc;

update appraisals
set salary = salary * case rating
                          when 5 then 1.15
                          when 4 then 1.10
                          when 3 then 1.05
                          else 1.00
                      end
returning emp_id,
          name,
          department,
          rating,
          round(salary / case rating
                             when 5 then 1.15
                             when 4 then 1.10
                             when 3 then 1.05
                             else 1.00
                         end, 2) as old_salary,
          salary as new_salary;