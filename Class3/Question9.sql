create table calls (
    call_id serial primary key,
    agent varchar(40),
    team varchar(20),
    minutes int,
    rating int,
    call_date date
);

insert into calls (agent, team, minutes, rating, call_date) values
('aarav sharma', 'support', 18, 5, '2026-12-01'),
('aarav sharma', 'support', 16, 4, '2026-12-02'),
('aarav sharma', 'support', 15, 5, '2026-12-03'),
('aarav sharma', 'support', 14, 4, '2026-12-04'),
('priya verma', 'support', 12, 4, '2026-12-01'),
('priya verma', 'support', 11, 3, '2026-12-02'),
('priya verma', 'support', 13, 5, '2026-12-04'),
('rohan mehta', 'billing', 22, 4, '2026-12-01'),
('rohan mehta', 'billing', 20, 3, '2026-12-02'),
('rohan mehta', 'billing', 25, 5, '2026-12-03'),
('neha gupta', 'billing', 19, 3, '2026-12-02'),
('neha gupta', 'billing', 17, 4, '2026-12-03'),
('neha gupta', 'billing', 16, 2, '2026-12-05'),
('vikram singh', 'sales', 10, 5, '2026-12-01'),
('vikram singh', 'sales', 14, 4, '2026-12-02'),
('vikram singh', 'sales', 12, 5, '2026-12-03'),
('vikram singh', 'sales', 11, 4, '2026-12-04'),
('ananya patel', 'sales', 15, 4, '2026-12-02'),
('ananya patel', 'sales', 13, 3, '2026-12-03'),
('ananya patel', 'sales', 12, 5, '2026-12-05'),
('ananya patel', 'sales', 16, 4, '2026-12-06');

select agent, count(*)
from calls
group by agent
having count(*) > 3;

select agent, sum(minutes)
from calls
group by agent
having sum(minutes) > 60;

select team, avg(rating)
from calls
group by team
having avg(rating) >= 4;

select agent, count(*)
from calls
where rating in (4, 5)
group by agent
having count(*) >= 2;

select team, count(*), avg(minutes)
from calls
group by team
having count(*) >= 5 and avg(minutes) < 15;

select agent, sum(minutes)
from calls
group by agent
having count(*) > 2
order by sum(minutes) desc
limit 2;