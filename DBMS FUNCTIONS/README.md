# Functions in DBMS

## PostgreSQL Functions

A **function** is a named block of code stored in the database. It can accept parameters, run SQL and procedural logic, and return a result. Functions make logic reusable.

```sql
CREATE OR REPLACE FUNCTION function_name(param data_type)
RETURNS return_type
LANGUAGE plpgsql
AS $$
DECLARE
    -- variables
BEGIN
    -- statements
    RETURN value;
END;
$$;
```

## Simple Function

```sql
CREATE OR REPLACE FUNCTION square(n INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN n * n;
END;
$$;

SELECT square(5);  -- 25
```

Useful tools inside functions:

- `SELECT ... INTO variable` stores a query result.
- `IF ... ELSIF ... ELSE ... END IF` handles conditions.
- `COALESCE(value, 0)` replaces NULL with a fallback.
- `RETURNS VOID` is used when nothing is returned.

## Chained Functions

One function calls another, so each does one small job.

```sql
CREATE OR REPLACE FUNCTION sum_of_squares(a INT, b INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN square(a) + square(b);
END;
$$;

SELECT sum_of_squares(3, 4);  -- 25
```

## PERFORM

In PL/pgSQL, `PERFORM` runs a query or function and discards the result. Use it instead of `SELECT` when the result is not needed.

```sql
DO $$
BEGIN
    PERFORM square(5);
END $$;
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Average with a parameter | [fn_01_average_price.sql](fn_01_average_price.sql) |
| 2 | Total with a join | [fn_02_total_order_amount.sql](fn_02_total_order_amount.sql) |
| 3 | Conditional discount | [fn_03_discount.sql](fn_03_discount.sql) |
| 4 | Multiple conditions | [fn_04_shipping_cost.sql](fn_04_shipping_cost.sql) |
| 5 | Update with VOID return | [fn_05_update_quantity.sql](fn_05_update_quantity.sql) |

### 1. Average Price by Category

**Signature:** `calculate_average_price(category_name VARCHAR) RETURNS INT`

**Schema `products`:** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255), `category` VARCHAR(255), `price` NUMERIC(10,2)

| product_id | name | category | price |
|------------|------|----------|-------|
| 1 | Laptop | Electronics | 1000 |
| 2 | TV | Electronics | 1500 |
| 3 | Shirt | Clothing | 50 |

**Expected:** `'Electronics'` → 1250.00, `'Clothing'` → 50.00

### 2. Total Order Amount by Email

Create `get_total_order_amount(customer_email VARCHAR)` returning `DECIMAL(10,2)`. Return 0.00 if there are no orders.

**Schema `customers`:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `email` VARCHAR(255) NOT NULL

**Schema `orders`:** `order_id` SERIAL PRIMARY KEY, `customer_id` INTEGER REFERENCES `customers`, `order_date` DATE NOT NULL, `amount` DECIMAL(10,2) NOT NULL

| customer_id | name | email |
|-------------|------|-------|
| 1 | John Doe | johndoe@example.com |
| 2 | Jane Smith | janesmith@example.com |
| 3 | Alice Johnson | alicej@example.com |

| order_id | customer_id | order_date | amount |
|----------|-------------|------------|--------|
| 101 | 1 | 2023-03-15 | 750.00 |
| 102 | 2 | 2023-03-16 | 200.00 |
| 103 | 1 | 2023-03-17 | 1200.00 |
| 104 | 3 | 2023-03-18 | 560.00 |

| Input email | Expected |
|-------------|----------|
| johndoe@example.com | 1950.00 |
| janesmith@example.com | 200.00 |
| alicej@example.com | 560.00 |
| nonexisting@example.com | 0.00 |

### 3. Order Discount

Create `calculate_discount(order_total NUMERIC)` that returns the discount amount.

| Order total | Discount |
|-------------|----------|
| 1000 or more | 10% |
| 500 to below 1000 | 5% |
| Below 500 | None |

**Expected:** 1200 → 120.0, 750 → 37.5, 300 → 0.0

### 4. Shipping Cost

**Signature:** `calculate_shipping_cost(order_total NUMERIC, shipping_distance NUMERIC) RETURNS NUMERIC`

| Order total | Distance (miles) | Shipping cost |
|-------------|------------------|---------------|
| 1000 or more | 50 or less | 5% of total |
| 1000 or more | Above 50 | 10% of total |
| Below 1000 | Any | Flat 50 |

**Expected:** (1200, 40) → 60.0, (1200, 60) → 120.0, (800, 30) → 50.0

### 5. Update Product Quantity

**Signature:** `update_product_quantity(id INT, new_quantity INT) RETURNS VOID`

Set `quantity_in_stock` to `new_quantity` for the given product.

**Schema `products`:** `product_id` SERIAL PRIMARY KEY, `product_name` VARCHAR NOT NULL, `price_per_unit` NUMERIC NOT NULL, `quantity_in_stock` INTEGER NOT NULL

| product_id | product_name | price_per_unit | quantity_in_stock |
|------------|--------------|----------------|-------------------|
| 1 | Product A | 25.00 | 100 |
| 2 | Product B | 15.00 | 50 |
| 3 | Product C | 10.00 | 200 |
