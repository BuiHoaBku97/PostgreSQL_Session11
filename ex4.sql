CREATE TABLE accounts (
account_id SERIAL PRIMARY KEY,
customer_name VARCHAR(100),
balance NUMERIC(12,2)
);

CREATE TABLE transactions (
trans_id SERIAL PRIMARY KEY,
account_id INT REFERENCES accounts (account_id),
amount NUMERIC(12,2),
trans_type VARCHAR(20), 
created_at TIMESTAMP DEFAULT NOW()
);

select * from accounts;
select * from transactions;

BEGIN;

DO $$
BEGIN
    IF (SELECT balance FROM accounts WHERE account_id = 1) < 100 THEN
        RAISE EXCEPTION 'Không đủ số dư';
    END IF;
END $$;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;

INSERT INTO transactions (account_id, amount, trans_type)
VALUES (1, 100, 'WITHDRAW');

COMMIT;

rollback