create table doctors (
    doctor_id int primary key,
    doctor_name varchar(50),
    specialty varchar(40)
);

create table patients (
    patient_id int primary key,
    patient_name varchar(50),
    city varchar(30)
);

create table appointments (
    appt_id int primary key,
    doctor_id int references doctors(doctor_id),
    patient_id int references patients(patient_id),
    appt_date date,
    fee numeric(8, 2)
);

insert into doctors (doctor_id, doctor_name, specialty) values
(1, 'dr. sharma', 'Cardiology'),
(2, 'dr. verma', 'Cardiology'),
(3, 'dr. mehta', 'Orthopedics'),
(4, 'dr. patel', 'Dermatology');

insert into patients (patient_id, patient_name, city) values
(1, 'aarav', 'bhopal'),
(2, 'priya', 'indore'),
(3, 'rohan', 'bhopal'),
(4, 'neha', 'gwalior'),
(5, 'vikram', 'jabalpur'),
(6, 'ananya', 'ujjain');

insert into appointments (appt_id, doctor_id, patient_id, appt_date, fee) values
(1, 1, 1, '2026-12-01', 1200.00),
(2, 1, 2, '2026-12-02', 1500.00),
(3, 1, 3, '2026-12-03', 1000.00),
(4, 1, 4, '2026-12-04', 1800.00),
(5, 2, 1, '2026-12-05', 1400.00),
(6, 2, 3, '2026-12-06', 1100.00),
(7, 2, 5, '2026-12-07', 1600.00),
(8, 3, 2, '2026-12-08', 900.00),
(9, 3, 4, '2026-12-09', 800.00),
(10, 3, 5, '2026-12-10', 950.00),
(11, 2, 4, '2026-12-11', 2000.00),
(12, 1, 5, '2026-12-12', 1700.00);

select a.appt_id, p.patient_name, d.doctor_name, a.appt_date
from appointments a
inner join patients p on a.patient_id = p.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
order by a.appt_id;

select a.appt_id, p.patient_name, d.doctor_name, d.specialty, a.appt_date, a.fee
from appointments a
inner join patients p on a.patient_id = p.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
where d.specialty = 'Cardiology'
order by a.appt_id;

select d.doctor_name, count(*), sum(a.fee)
from appointments a
inner join doctors d on a.doctor_id = d.doctor_id
group by d.doctor_name
order by d.doctor_name;

select d.doctor_name, count(*)
from appointments a
inner join doctors d on a.doctor_id = d.doctor_id
group by d.doctor_name
having count(*) > 2;

select a.appt_id, p.patient_name, d.doctor_name, a.fee
from appointments a
inner join patients p on a.patient_id = p.patient_id
inner join doctors d on a.doctor_id = d.doctor_id
order by a.fee desc
limit 3;