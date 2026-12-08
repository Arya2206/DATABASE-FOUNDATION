# Transaction Control Language (TCL)

## What is a Transaction?

A **transaction** is a sequence of operations treated as one logical unit of work. Either all of its changes are saved, or none are. For example, a money transfer must both debit one account and credit another.

## Important Parts of a Transaction

| Part | Purpose |
|------|---------|
| `BEGIN` | Starts the transaction |
| Operations | `SELECT`, `INSERT`, `UPDATE`, `DELETE` |
| `COMMIT` or `ROLLBACK` | Ends it by saving or discarding the changes |

## Transaction Management

The DBMS manages transactions to guarantee the **ACID** properties:

| Property | Meaning |
|----------|---------|
| Atomicity | All operations happen, or none do |
| Consistency | The database moves from one valid state to another |
| Isolation | Concurrent transactions do not interfere improperly |
| Durability | Committed changes survive failures |

## COMMIT

Permanently saves all changes of the current transaction.

```sql
BEGIN;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 101;
COMMIT;
```

## ROLLBACK

Undoes all uncommitted changes of the current transaction. It cannot undo a transaction that is already committed.

```sql
BEGIN;
DELETE FROM employees WHERE emp_id = 104;
ROLLBACK;
```

## SAVEPOINT

A named point inside a transaction. You can roll back to it without discarding the work done before it.

```sql
BEGIN;
INSERT INTO departments VALUES (1, 'HR');
SAVEPOINT first_insert;
INSERT INTO departments VALUES (2, 'IT');
ROLLBACK TO SAVEPOINT first_insert;
COMMIT;
```

Only the `HR` row is saved.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | SAVEPOINT and partial rollback | [tcl_01_savepoint.sql](tcl_01_savepoint.sql) |
| 2 | Atomic fund transfer | [tcl_02_fund_transfer.sql](tcl_02_fund_transfer.sql) |
| 3 | COMMIT and ROLLBACK | [tcl_03_commit_rollback.sql](tcl_03_commit_rollback.sql) |

### 1. Smart City: Partial Rollback

**Schema `customers`:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `email` VARCHAR(255) NOT NULL, `address` TEXT, `phone_number` VARCHAR(50)

| customer_id | name | email | address | phone_number |
|-------------|------|-------|---------|--------------|
| 1 | John Doe | johndoe@email.com | 123 Apple St. | 123-456-7890 |
| 2 | Jane Smith | janesmith@email.com | 456 Orange Ave. | 234-567-8901 |
| 3 | Bob Johnson | bobj@email.com | 789 Banana Rd. | 345-678-9012 |
| 4 | Alice Brown | alice@email.com | 321 Cherry Blvd. | 456-789-0123 |
| 5 | Gary White | garyw@email.com | 654 Peach Dr. | 567-890-1234 |

Write a transaction that:

1. Sets `phone_number` to `111-111-1111` where `customer_id <= 3`.
2. Creates a savepoint `sp1`.
3. Sets `phone_number` to `999-999-9999` where `customer_id > 3`.
4. Rolls back to `sp1`.
5. Commits.

### 2. Peer-to-Peer Lending: Transfer Funds

Transfer $500 from David to Ramana atomically. Commit only if both updates succeed.

**Schema `accounts`:** `account_id` INT PRIMARY KEY, `account_name` VARCHAR(255) NOT NULL, `balance` DECIMAL NOT NULL CHECK (balance >= 500 AND balance <= 2000)

| account_id | account_name | Balance before | Expected balance after |
|------------|--------------|----------------|------------------------|
| 1 | David | 1500.00 | 1000.00 |
| 2 | Ramana | 1000.00 | 1500.00 |

### 3. Two Transactions: Commit and Rollback

**Schema `accounts`:** `account_id` INT PRIMARY KEY, `account_name` VARCHAR(255) NOT NULL, `balance` DECIMAL NOT NULL

1. **First transaction:** move $200 from Elon Musk to Bill Gates, then commit.
2. **Second transaction:** it contains given, non-editable code (Bill Gates to Sundar Pichai) with redundant changes. Roll it back so that only the first transaction's changes remain.

| account_id | account_name | Balance before | Expected balance after |
|------------|--------------|----------------|------------------------|
| 101 | Elon Musk | 1000.00 | 800.00 |
| 102 | Bill Gates | 500.00 | 700.00 |
| 103 | Sundar Pichai | 1500.00 | 1500.00 |
