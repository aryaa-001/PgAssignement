create table results (
    roll_no int primary key,
    student_name varchar(50),
    class varchar(5),
    maths int,
    science int,
    exam_date date
);

insert into results (roll_no, student_name, class, maths, science, exam_date) values
(1, 'aarav sharma', '10A', 92, 88, '2026-12-10'),
(2, 'priya verma', '10A', 78, 85, '2026-12-10'),
(3, 'rohan mehta', '10A', 64, null, '2026-12-11'),
(4, 'neha gupta', '10A', 85, 91, '2026-12-12'),
(5, 'vikram singh', '10B', 95, 94, '2026-12-10'),
(6, 'ananya patel', '10B', 72, 76, '2026-12-13'),
(7, 'kiran rao', '10B', 88, 82, '2026-12-11'),
(8, 'pooja nair', '10B', 69, null, '2026-12-14'),
(9, 'siddharth joshi', '10C', 90, 89, '2026-12-12'),
(10, 'meera iyer', '10C', 81, 87, '2026-12-13'),
(11, 'arjun das', '10C', 74, 70, '2026-12-15'),
(12, 'tanya kapoor', '10C', 96, 93, '2026-12-15');

select * from results
order by student_name asc;

select roll_no, student_name, maths from results
order by maths desc;

select class, student_name, maths from results
order by class asc, maths desc;

select student_name, maths, science, (maths + science) as total from results
order by total desc nulls last
limit 5;

select roll_no, student_name, maths from results
where class = '10A'
order by maths asc
limit 3;

select student_name, science from results
order by science desc nulls last;

select * from results
order by exam_date desc;