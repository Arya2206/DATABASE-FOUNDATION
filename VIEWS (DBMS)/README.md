# Views in DBMS

A **view** is a virtual table based on the result of a `SELECT` query. A regular view stores the query, not the data, so it shows the current data of the underlying tables each time it is queried.

## Why Use Views

- Simplify complex or frequently used queries
- Show users only the columns and rows they need
- Help restrict access to sensitive data, when permissions are granted on the view instead of the table

## CREATE VIEW

```sql
CREATE VIEW view_name AS
SELECT column1, column2, ...
FROM table_name
WHERE condition;
```

The `WHERE` clause is optional. A view is queried like a table:

```sql
SELECT * FROM view_name;
```

**Example**

```sql
CREATE VIEW it_employees AS
SELECT name, salary
FROM employees
WHERE department = 'IT';
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | CREATE VIEW | [view_01_product_view.sql](view_01_product_view.sql) |

### 1. CodeTantra: Product View

Create a view named `product_view` that shows `name`, `category`, `price`, `description` and `stock_quantity` for all products.

**Schema `products`:** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `category` VARCHAR(100), `price` NUMERIC(10,2) NOT NULL, `description` TEXT, `stock_quantity` INTEGER

| product_id | name | category | price | description | stock_quantity |
|------------|------|----------|-------|-------------|----------------|
| 1 | Smartphone | Electronics | 999.99 | High-end smartphone | 50 |
| 2 | T-shirt | Clothing | 19.99 | Cotton t-shirt | 200 |
| 3 | Backpack | Accessories | 49.99 | Durable backpack | 100 |
| 4 | Headphones | Electronics | 59.99 | Noise-cancelling | 75 |
| 5 | Coffee Mug | Homeware | 8.99 | Ceramic mug | 150 |

**Expected output:** querying `product_view` returns all five products with the five columns listed above (without `product_id`).
