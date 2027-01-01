create table flights (
    flight_id serial primary key,
    airline varchar(30),
    from_city varchar(30),
    to_city varchar(30),
    fare numeric(8, 2),
    seats_left int,
    travel_date date
);

insert into flights (airline, from_city, to_city, fare, seats_left, travel_date) values
('indigo', 'indore', 'delhi', 4200.00, 25, '2027-01-10'),
('air india', 'indore', 'delhi', 6200.00, 12, '2027-01-10'),
('spicejet', 'indore', 'delhi', 3800.00, 60, '2027-01-12'),
('indigo', 'indore', 'mumbai', 4700.00, 8, '2027-01-10'),
('air india', 'indore', 'goa', 5500.00, 3, '2027-01-15'),
('indigo', 'bhopal', 'goa', 4900.00, 4, '2027-01-15'),
('indigo', 'bhopal', 'delhi', 3500.00, 18, '2027-01-10'),
('air india', 'bhopal', 'mumbai', 5800.00, 14, '2027-01-10'),
('spicejet', 'bhopal', 'goa', 3600.00, 2, '2027-01-12'),
('indigo', 'mumbai', 'delhi', 5100.00, 75, '2027-01-10'),
('air india', 'goa', 'mumbai', 3900.00, 20, '2027-01-15'),
('spicejet', 'delhi', 'goa', 6400.00, 9, '2027-01-12');

select * from flights
where from_city = 'indore' and to_city = 'delhi'
order by flight_id;

select * from flights
where from_city = 'indore' and to_city = 'delhi' and fare < 5000
order by flight_id;

select * from flights
where to_city = 'mumbai' or to_city = 'goa'
order by flight_id;

select * from flights
where (airline = 'indigo' or airline = 'air india')
  and from_city = 'bhopal'
  and seats_left >= 10
order by flight_id;

select * from flights
where travel_date = date '2027-01-10'
  and (fare < 4000 or seats_left > 50)
order by flight_id;

update flights
set fare = fare + 500
where to_city = 'goa' and seats_left < 5
returning *;