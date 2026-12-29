create table patients (
    patient_id int primary key,
    patient_name varchar(100) not null,
    gender char(1) not null,
    age smallint not null,
    blood_group varchar(5) not null,
    phone varchar(15) unique not null,
    weight_kg numeric(5, 2),
    bill_amount numeric(10, 2),
    admit_date date not null,
    admit_time time not null,
    discharged_at timestamp,
    is_insured boolean not null,
    medical_history text
);

select column_name, data_type from information_schema.columns where table_name = 'patients';