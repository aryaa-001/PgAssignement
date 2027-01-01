create table students (
    student_id int primary key,
    name varchar(60) not null,
    city varchar(40)
);

create table exams (
    exam_id int primary key,
    subject varchar(40) not null,
    max_marks int not null
);

create table results (
    result_id serial primary key,
    student_id int references students(student_id),
    exam_id int references exams(exam_id),
    marks int
);

insert into students (student_id, name, city) values
(1, 'aarav sharma', 'bhopal'),
(2, 'priya verma', 'indore'),
(3, 'rohan mehta', 'gwalior'),
(4, 'neha gupta', 'jabalpur'),
(5, 'vikram singh', 'ujjain'),
(6, 'ananya patel', 'delhi'),
(7, 'kiran rao', 'pune');

insert into exams (exam_id, subject, max_marks) values
(101, 'Maths', 100),
(102, 'Physics', 100),
(103, 'Chemistry', 100),
(104, 'Biology', 100),
(105, 'History', 100);

insert into results (student_id, exam_id, marks) values
(1, 101, 88),
(1, 102, 74),
(1, 103, 81),
(2, 101, 92),
(2, 102, 65),
(2, 104, 79),
(3, 101, 54),
(3, 103, 48),
(3, 104, 62),
(4, 102, 71),
(4, 103, 66),
(5, 104, 42),
(5, 102, 55),
(6, 101, 84),
(6, 103, 77),
(6, 104, 90);

select result_id, student_id, exam_id, marks
from results
where marks > (select avg(marks) from results)
order by result_id;

select name
from students
where student_id in (
    select distinct student_id
    from results
    where exam_id in (
        select exam_id
        from exams
        where subject = 'Maths'
    )
)
order by name;

select student_id, name, city
from students
where student_id not in (
    select distinct student_id
    from results
    where student_id is not null
)
order by student_id;

select student_id, name, city
from students s
where not exists (
    select 1
    from results r
    where r.student_id = s.student_id
)
order by student_id;

select exam_id, subject, max_marks
from exams
where exam_id not in (
    select distinct exam_id
    from results
    where exam_id is not null
)
order by exam_id;

select student_id, avg_marks
from (
    select student_id, avg(marks) as avg_marks
    from results
    group by student_id
) sub
where avg_marks > 60
order by student_id;

update results
set marks = marks + 5
where exam_id = (
    select exam_id
    from exams
    where subject = 'Physics'
)
returning result_id, student_id, exam_id, marks;