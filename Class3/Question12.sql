create table routes (
    route_id int primary key,
    from_city varchar(30),
    to_city varchar(30),
    fare numeric(8, 2)
);

create table bookings (
    booking_id int primary key,
    route_id int references routes(route_id),
    passenger varchar(40),
    travel_date date,
    seats int
);

insert into routes (route_id, from_city, to_city, fare) values
(1, 'indore', 'bhopal', 450.00),
(2, 'indore', 'ujjain', 220.00),
(3, 'indore', 'pune', 1350.00),
(4, 'bhopal', 'gwalior', 780.00),
(5, 'bhopal', 'jabalpur', 690.00),
(6, 'ujjain', 'delhi', 1650.00);

insert into bookings (booking_id, route_id, passenger, travel_date, seats) values
(101, 1, 'aarav sharma', '2027-01-05', 2),
(102, 1, 'priya verma', '2027-01-05', 1),
(103, 1, 'rohan mehta', '2027-01-06', 3),
(104, 2, 'neha gupta', '2027-01-05', 2),
(105, 2, 'vikram singh', '2027-01-07', 1),
(106, 2, 'ananya patel', '2027-01-08', 4),
(107, 4, 'kiran rao', '2027-01-06', 2),
(108, 4, 'pooja nair', '2027-01-07', 1),
(109, 4, 'siddharth joshi', '2027-01-09', 2),
(110, 5, 'meera iyer', '2027-01-08', 3),
(111, 5, 'arjun das', '2027-01-10', 2),
(112, null, 'tanya kapoor', '2027-01-11', 1);

select r.route_id, r.from_city, r.to_city, b.passenger
from bookings b
right join routes r on b.route_id = r.route_id
order by r.route_id, b.booking_id;

select r.route_id, r.from_city, r.to_city
from bookings b
right join routes r on b.route_id = r.route_id
where b.booking_id is null
order by r.route_id;

select r.route_id, r.from_city, r.to_city, count(b.booking_id), coalesce(sum(b.seats), 0)
from bookings b
right join routes r on b.route_id = r.route_id
group by r.route_id, r.from_city, r.to_city
order by r.route_id;

select r.route_id, r.from_city, r.to_city, b.booking_id, b.passenger, b.seats
from bookings b
right join routes r
  on b.route_id = r.route_id
 and r.from_city = 'indore'
where r.from_city = 'indore'
order by r.route_id, b.booking_id;

select r.route_id, r.from_city, r.to_city, b.passenger
from routes r
left join bookings b on r.route_id = b.route_id
order by r.route_id, b.booking_id;

select r.route_id, r.from_city, r.to_city, b.passenger
from bookings b
inner join routes r on b.route_id = r.route_id
order by r.route_id, b.booking_id;