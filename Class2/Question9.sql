create table accounts (
    account_no int primary key,
    holder_name varchar(50) not null,
    branch varchar(30),
    balance numeric(12, 2) not null check (balance >= 0),
    account_type varchar(20) default 'Savings'
);

insert into accounts (account_no, holder_name, branch, balance, account_type) values
(1001, 'aarav sharma', 'mg road', 15000.00, 'Savings'),
(1002, 'priya verma', 'civil lines', 8000.00, 'Savings'),
(1003, 'rohan mehta', 'station road', 4500.00, 'Savings'),
(1004, 'neha gupta', 'arera colony', 2000.00, 'Savings'),
(1005, 'vikram singh', 'mp nagar', 25000.00, 'Current');

update accounts
set balance = balance + 2500.00
where account_no = 1003
returning *;

update accounts
set balance = balance - 1000.00
where account_no = 1001
returning *;

update accounts
set branch = 'new market',
    account_type = 'Current'
where account_no = 1002
returning *;

update accounts
set account_type = default
where account_no = 1005
returning *;

update accounts
set balance = balance - 5000.00
where account_no = 1004
returning *;