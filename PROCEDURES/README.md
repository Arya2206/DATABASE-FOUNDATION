# Stored Procedures

## Procedures in PL/pgSQL

A **stored procedure** is a named block of code saved in the database and run with `CALL`. It is used to perform actions such as inserting, updating or moving data.

```sql
CREATE OR REPLACE PROCEDURE procedure_name(param data_type)
LANGUAGE plpgsql
AS $$
BEGIN
    -- statements
END;
$$;

CALL procedure_name(value);
```

## Procedure vs Function

| Feature | Procedure | Function |
|---------|-----------|----------|
| Called with | `CALL` | `SELECT` or in an expression |
| Return value | No `RETURNS` clause; can use `OUT` parameters | Declares a return type (can be `VOID`) |
| COMMIT / ROLLBACK inside | Allowed, with restrictions | Not allowed |

## Example

```sql
CREATE OR REPLACE PROCEDURE raise_salary(p_emp_id INT, p_amount NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE employees
    SET salary = salary + p_amount
    WHERE emp_id = p_emp_id;
END;
$$;

CALL raise_salary(101, 5000);
```

## Transaction Control in Procedures

A procedure can end the current transaction with `COMMIT` or `ROLLBACK`, and a new one starts automatically.

```sql
CREATE OR REPLACE PROCEDURE add_departments()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO departments VALUES (1, 'HR');
    COMMIT;      -- saved
    INSERT INTO departments VALUES (2, 'IT');
    ROLLBACK;    -- discarded
END;
$$;
```

Restrictions:

- It does not work if `CALL` is run inside an explicit transaction block (`BEGIN ... COMMIT`).
- `COMMIT` and `ROLLBACK` cannot be used inside a block that has an `EXCEPTION` clause.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Archive old records | [sp_01_archive_old_orders.sql](sp_01_archive_old_orders.sql) |

### 1. Library: Archive Old Orders

Create the procedure `archive_old_orders()` that:

1. Inserts records dated before 1 January 2022 from `orders` into `archived_orders`.
2. Deletes the same records from `orders`.

**Schema (`orders` and `archived_orders`):** `order_id` SERIAL PRIMARY KEY, `user_id` INT, `order_date` DATE, `total` NUMERIC(10,2)

**`orders` before** (`archived_orders` is empty)

| order_id | user_id | order_date | total |
|----------|---------|------------|-------|
| 1 | 101 | 2021-01-01 | 100.00 |
| 2 | 102 | 2022-01-02 | 150.00 |
| 3 | 103 | 2020-01-01 | 200.00 |
| 4 | 104 | 2018-05-10 | 300.00 |
| 5 | 105 | 2021-02-15 | 400.00 |
| 6 | 106 | 2021-11-20 | 500.00 |
| 7 | 107 | 2022-03-25 | 600.00 |

**`orders` after**

| order_id | user_id | order_date | total |
|----------|---------|------------|-------|
| 2 | 102 | 2022-01-02 | 150.00 |
| 7 | 107 | 2022-03-25 | 600.00 |

**`archived_orders` after**

| order_id | user_id | order_date | total |
|----------|---------|------------|-------|
| 1 | 101 | 2021-01-01 | 100.00 |
| 3 | 103 | 2020-01-01 | 200.00 |
| 4 | 104 | 2018-05-10 | 300.00 |
| 5 | 105 | 2021-02-15 | 400.00 |
| 6 | 106 | 2021-11-20 | 500.00 |
