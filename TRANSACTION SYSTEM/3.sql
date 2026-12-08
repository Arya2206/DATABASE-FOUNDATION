-- First Transaction: Elon Musk sends $200 to Bill Gates
BEGIN;

-- Deduct $200 from Elon Musk's account
update accounts
set balance = balance - 200
where account_name = 'Elon Musk';

update accounts
set balance = balance + 200
where account_name = 'Bill Gates';
savepoint sp1;


-- Add $200 to Bill Gates's account



-- Commit the first transaction (this is the first commit)



-- Second Transaction: Bill Gates tries to send $500 to Sundar Pichai
BEGIN;

-- Deduct $500 from Bill Gates's account
UPDATE accounts
SET balance = balance - 500
WHERE account_name = 'Bill Gates';

-- Add $500 to Sundar Pichai's account
UPDATE accounts
SET balance = balance + 500
WHERE account_name = 'Sundar Pichai';

-- Rollback
rollback to savepoint sp1;

COMMIT;
