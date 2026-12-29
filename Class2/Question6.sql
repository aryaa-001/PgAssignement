create table employees (
    emp_id serial primary key,
    emp_name varchar(50) not null,
    salary numeric(10, 2) not null check (salary > 0),
    bonus numeric(10, 2),
    constraint chk_emp_bonus_positive check (bonus >= 0),
    constraint chk_emp_bonus_limit check (bonus <= salary)
);

create table projects (
    project_id serial primary key,
    title varchar(80) not null,
    start_date date,
    end_date date,
    constraint chk_projects_dates check (end_date >= start_date)
);

alter table projects
add column team_size int,
add constraint chk_projects_team check (team_size >= 2);

select conrelid::regclass as table_name, conname, pg_get_constraintdef(oid) as rule
from pg_constraint
where contype = 'c'
and conrelid in ('employees'::regclass, 'projects'::regclass);