START TRANSACTION;

-- First update
UPDATE customers
SET phone_number = '111-111-1111'
WHERE customer_id <= 3;

-- Create a SAVEPOINT named sp1
savepoint sp1;

-- Second update (should be undone)
UPDATE customers
SET phone_number = '999-999-9999'
WHERE customer_id > 3;

-- Rollback to the SAVEPOINT sp1
rollback to savepoint sp1;

-- Commit transaction
commit;
