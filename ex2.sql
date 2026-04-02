CREATE TABLE accounts (
	account_id SERIAL PRIMARY KEY,
	owner_name VARCHAR(100),
	balance NUMERIC(10,2)
);

INSERT INTO accounts (owner_name, balance) 
VALUES ('A', 500.00),
		('B', 300.00);

select * from accounts;

begin;

update accounts
set balance = balance - 100
where owner_name = 'A';

update accounts
set balance = balance + 100
where owner_name = 'C'; -- wrong user name

rollback; -- test rollback