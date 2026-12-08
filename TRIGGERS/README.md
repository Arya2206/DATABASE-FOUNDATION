# Triggers in DBMS

## Triggers

A **trigger** runs a function automatically when a specified event, such as `INSERT`, `UPDATE`, `DELETE` or `TRUNCATE`, happens on a table or view. It is used for validation, logging and keeping related data up to date.

## Trigger Timing

| Timing | Runs | Typical use |
|--------|------|-------------|
| BEFORE | Before the change | Validate or modify the new data |
| AFTER | After the change | Logging, updating other tables |
| INSTEAD OF | In place of the change (views) | Making views writable |

## Trigger Levels

| Level | Runs |
|-------|------|
| `FOR EACH ROW` | Once per affected row |
| `FOR EACH STATEMENT` | Once per SQL statement |

In row-level triggers, `NEW` is the new row (INSERT, UPDATE) and `OLD` is the previous row (UPDATE, DELETE).

## Creating a Trigger

First create a trigger function, then attach it to a table.

```sql
CREATE OR REPLACE FUNCTION function_name()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    -- logic
    RETURN NEW;
END;
$$;

CREATE TRIGGER trigger_name
AFTER INSERT ON table_name
FOR EACH ROW
EXECUTE FUNCTION function_name();
```

## BEFORE INSERT for Data Validation

```sql
CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.salary <= 0 THEN
        RAISE EXCEPTION 'Salary must be positive';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER validate_salary
BEFORE INSERT ON employees
FOR EACH ROW
EXECUTE FUNCTION check_salary();
```

## Dropping, Replacing and Enabling Triggers

```sql
DROP TRIGGER IF EXISTS validate_salary ON employees;

-- PostgreSQL 14 and later
CREATE OR REPLACE TRIGGER trigger_name
AFTER INSERT ON table_name
FOR EACH ROW EXECUTE FUNCTION function_name();

ALTER TABLE employees DISABLE TRIGGER validate_salary;
ALTER TABLE employees ENABLE TRIGGER validate_salary;
```

`ALTER TRIGGER` can rename a trigger, but cannot change its timing, event or function.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Update stock after an order | [trg_01_update_product_stock.sql](trg_01_update_product_stock.sql) |
| 2 | Replace a logging trigger | [trg_02_update_email_log.sql](trg_02_update_email_log.sql) |

### 1. CodeKraft: Update Product Stock

Create the trigger `update_product_stock` that executes `update_product_stock_function` after an insert on `orders`. The function must:

1. Raise `ERROR: Invalid product ID` if the product does not exist.
2. Otherwise, subtract the ordered `quantity` from the product's `stock_quantity`.

**Schema `products`:** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `category` VARCHAR(100), `price` NUMERIC(10,2) NOT NULL, `description` TEXT, `stock_quantity` INTEGER

| product_id | name | category | price | description | stock_quantity |
|------------|------|----------|-------|-------------|----------------|
| 1 | Smartphone | Electronics | 999.99 | High-end smartphone | 50 |
| 2 | T-shirt | Clothing | 19.99 | Cotton t-shirt | 200 |
| 3 | Backpack | Accessories | 49.99 | Durable backpack | 100 |
| 4 | Headphones | Electronics | 59.99 | Noise-cancelling | 75 |
| 5 | Coffee Mug | Homeware | 8.99 | Ceramic mug | 150 |

**`orders`**

| order_id | product_id | quantity | price |
|----------|------------|----------|-------|
| 1 | 1 | 2 | 999.98 |
| 2 | 2 | 1 | 899.99 |
| 3 | 3 | 5 | 499.95 |

### 2. CodeTantra: Update Email Log

The existing trigger `update_email_log` logs a new customer's email into `logs.message`. Replace the trigger and `update_email_log_function()` so that, after each insert into `customers`, `date_insert` is also recorded using `NOW()`.

**Schema `customers`:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `email` VARCHAR(255) NOT NULL, `address` TEXT, `phone_number` VARCHAR(50)

**Schema `logs`:** `message` TEXT, `date_insert` TIMESTAMP

| customer_id | name | email | address | phone_number |
|-------------|------|-------|---------|--------------|
| 1 | John Doe | johndoe@email.com | 123 Apple St. | 123-456-7890 |
| 2 | Jane Smith | janesmith@email.com | 456 Orange Ave. | 234-567-8901 |

**Sample output of `logs`**

| message | date_insert |
|---------|-------------|
| johndoe@email.com | 2022-09-27 08:56:08.737599 |
| janesmith@email.com | 2022-09-27 08:57:08.637589 |
