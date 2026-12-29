create table bookings (
    booking_id serial primary key,
    guest_name varchar(50) not null,
    room_no int not null,
    guests int not null default 1,
    status varchar(20) not null default 'Booked',
    is_paid boolean default false,
    booked_at timestamp default current_timestamp
);

alter table bookings
add column meal_plan varchar(20);

alter table bookings
alter column meal_plan set default 'Breakfast';

select column_name, column_default, is_nullable
from information_schema.columns
where table_name = 'bookings'
order by ordinal_position;