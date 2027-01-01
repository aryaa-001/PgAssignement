create table marks (
    id serial primary key,
    student_name varchar(50),
    course varchar(20),
    semester int,
    subject varchar(30),
    score int
);

insert into marks (student_name, course, semester, subject, score) values
('aarav sharma', 'BCA', 1, 'dbms', 82),
('priya verma', 'BCA', 1, 'dbms', 74),
('rohan mehta', 'BCA', 1, 'c programming', 65),
('neha gupta', 'BCA', 1, 'c programming', 35),
('vikram singh', 'BCA', 2, 'dbms', 91),
('ananya patel', 'BCA', 2, 'data structures', 78),
('kiran rao', 'BCA', 2, 'data structures', 88),
('pooja nair', 'BBA', 1, 'accounting', 70),
('siddharth joshi', 'BBA', 1, 'accounting', 38),
('meera iyer', 'BBA', 1, 'marketing', 84),
('arjun das', 'BBA', 1, 'marketing', 79),
('tanya kapoor', 'BBA', 2, 'accounting', 86),
('karan malhotra', 'BBA', 2, 'finance', 92),
('simran kaur', 'BBA', 2, 'finance', 67),
('rahul yadav', 'BSc', 1, 'physics', 73),
('divya menon', 'BSc', 1, 'physics', 89),
('amit tiwari', 'BSc', 1, 'mathematics', 32),
('sneha reddy', 'BSc', 1, 'mathematics', 95),
('nitin pandey', 'BSc', 2, 'physics', 81),
('kavita bose', 'BSc', 2, 'mathematics', 76),
('harsh verma', 'BSc', 2, 'chemistry', 84);

select course, count(*)
from marks
group by course;

select course, avg(score)
from marks
group by course
order by avg(score) desc;

select subject, sum(score), avg(score)
from marks
group by subject;

select course, semester, count(*), avg(score)
from marks
group by course, semester
order by course, semester;

select course, avg(score)
from marks
where score >= 40
group by course;

select subject, avg(score)
from marks
group by subject
order by avg(score) desc
limit 2;