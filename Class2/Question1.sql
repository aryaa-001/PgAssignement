create table doctors (
    doctor_id int,
    doctor_name varchar(50),
    specialization varchar(40),
    phone varchar(15)
);

select conname, contype from pg_constraint where conrelid = 'doctors'::regclass;

alter table doctors
add primary key (doctor_id);

create table patients (
    patient_id int primary key,
    aadhaar_no char(12),
    patient_name varchar(50),
    city varchar(30)
);

create table appointments (
    doctor_id int,
    patient_id int,
    visit_date date,
    reason text,
    primary key (doctor_id, patient_id, visit_date)
);