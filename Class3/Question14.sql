create table deposits (
    id serial primary key,
    account_no int,
    amount numeric(10, 2),
    txn_date date
);

create table withdrawals (
    id serial primary key,
    account_no int,
    amount numeric(10, 2),
    txn_date date
);

insert into deposits (account_no, amount, txn_date) values
(1001, 15000.00, '2026-12-01'),
(1001, 3000.00, '2026-12-05'),
(1001, 8000.00, '2026-12-10'),
(1001, 2500.00, '2026-12-15'),
(1002, 20000.00, '2026-12-02'),
(1002, 6500.00, '2026-12-08'),
(1002, 4000.00, '2026-12-14'),
(1003, 12000.00, '2026-12-03'),
(1003, 7500.00, '2026-12-11');

insert into withdrawals (account_no, amount, txn_date) values
(1001, 3000.00, '2026-12-05'),
(1001, 2000.00, '2026-12-07'),
(1001, 6000.00, '2026-12-12'),
(1001, 1500.00, '2026-12-18'),
(1002, 5500.00, '2026-12-06'),
(1002, 9000.00, '2026-12-16'),
(1002, 2000.00, '2026-12-20'),
(1003, 4500.00, '2026-12-09'),
(1003, 7000.00, '2026-12-19');

select txn_date, amount, 'Deposit' as type
from deposits
where account_no = 1001
union all
select txn_date, amount, 'Withdrawal' as type
from withdrawals
where account_no = 1001
order by txn_date;

select account_no from deposits
union
select account_no from withdrawals
order by account_no;

select txn_date, amount
from deposits
where account_no = 1001
union
select txn_date, amount
from withdrawals
where account_no = 1001
order by txn_date;

select txn_date, amount
from deposits
where account_no = 1001
union all
select txn_date, amount
from withdrawals
where account_no = 1001
order by txn_date;

select account_no, amount, txn_date
from deposits
where amount > 5000
union all
select account_no, amount, txn_date
from withdrawals
where amount > 5000
order by amount desc;

select account_no, count(*)
from (
    select account_no from deposits
    union all
    select account_no from withdrawals
) txns
group by account_no
order by account_no;