create table patients (
    patient_id serial primary key,
    name varchar(50),
    gender char(1),
    age int,
    ward varchar(20),
    doctor varchar(40),
    insurance_no varchar(20),
    admitted_on date
);

insert into patients (name, gender, age, ward, doctor, insurance_no, admitted_on) values
('Suresh Kumar', 'M', 65, 'ICU', 'dr. sharma', 'INS-101', '2026-12-10'),
('Sneha Patel', 'F', 34, 'General', 'dr. verma', 'INS-102', '2026-12-12'),
('Rohan Mehta', 'M', 72, 'ICU', 'dr. sharma', null, '2026-12-14'),
('Sunita Rao', 'F', 68, 'ICU', 'dr. mehta', 'INS-103', '2026-12-16'),
('Amit Verma', 'M', 45, 'General', 'dr. patel', null, '2026-12-18'),
('Priya Singh', 'F', 29, 'Private', 'dr. verma', 'INS-104', '2026-12-19'),
('Vikram Joshi', 'M', 78, 'General', 'dr. mehta', 'INS-105', '2026-12-20'),
('Neha Gupta', 'F', 62, 'General', 'dr. patel', null, '2026-12-21'),
('Siddharth Nair', 'M', 51, 'Private', 'dr. sharma', 'INS-106', '2026-12-22'),
('Ananya Das', 'F', 41, 'ICU', 'dr. verma', 'INS-107', '2026-12-23'),
('Karan Kapoor', 'M', 80, 'Private', 'dr. mehta', null, '2026-12-24'),
('Pooja Iyer', 'F', 55, 'General', 'dr. patel', 'INS-108', '2026-12-25');

select count(*) as total_patients
from patients;

select count(insurance_no) as insured
from patients;

select count(distinct doctor) as total_doctors
from patients;

select count(*) as icu_patients
from patients
where ward = 'ICU';

select count(*) as senior_patients
from patient
where age between 60 and 80;

select count(*) as female_general_or_icu
from patients
where gender = 'F' and ward in ('General', 'ICU');

select count(*) as names_starting_with_s
from patients
where name like 'S%';

select count(*) as last_7_days_patients
from patients
where admitted_on between date '2026-12-19' and date '2026-12-25';