create table students (
    roll_no int primary key,
    student_name varchar(50),
    aadhaar_no char(12) unique
);

create table exam_seats (
    seat_id serial primary key,
    exam_id int,
    hall_no int,
    seat_no int,
    roll_no int,
    constraint uq_exam_hall_seat unique (exam_id, hall_no, seat_no),
    constraint uq_exam_roll unique (exam_id, roll_no)
);

alter table students
add column email varchar(100),
add constraint uq_students_email unique (email);

select conrelid::regclass as table_name, conname, contype
from pg_constraint
where conrelid in ('students'::regclass, 'exam_seats'::regclass)
order by table_name, conname;