# SQL Operators

Operators are symbols or keywords used to perform comparisons and calculations, mostly inside the `WHERE` clause.

## Comparison Operators

| Operator | Meaning |
|----------|---------|
| `=` | Equal to |
| `<>` or `!=` | Not equal to |
| `>` / `<` | Greater than / less than |
| `>=` / `<=` | Greater than or equal / less than or equal |

```sql
SELECT * FROM employees WHERE salary > 45000;
```

## Logical Operators

| Operator | Returns a row when |
|----------|--------------------|
| `AND` | all conditions are true |
| `OR` | at least one condition is true |
| `NOT` | the condition is false |

`AND` is evaluated before `OR`. Use parentheses to keep grouped conditions clear.

```sql
SELECT * FROM employees
WHERE (department = 'IT' AND salary > 55000)
   OR (department = 'HR' AND salary < 50000);
```

## Other Common Operators

| Operator | Use | Example |
|----------|-----|---------|
| `BETWEEN` | Within a range (inclusive) | `salary BETWEEN 40000 AND 55000` |
| `IN` | Matches any value in a list | `department IN ('IT', 'HR')` |
| `LIKE` | Pattern matching | `name LIKE 'A%'` |
| `IS NULL` | Checks for a missing value | `department IS NULL` |
| `+ - * / %` | Arithmetic | `salary * 12` |

## Sorting and Limiting Results

`ORDER BY` sorts the rows and `LIMIT` restricts how many are returned. They are clauses rather than operators, but are often used with them.

```sql
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 2;
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | AND / OR | [op_01_filter_products.sql](op_01_filter_products.sql) |
| 2 | ORDER BY and LIMIT | [op_02_cheapest_electronics.sql](op_02_cheapest_electronics.sql) |

**Schema for `products` (both questions):** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `category` VARCHAR(255) NOT NULL, `quantity` INTEGER NOT NULL, `price` DECIMAL NOT NULL

### 1. Retail Chain: Filter Inventory

| product_id | name | category | quantity | price |
|------------|------|----------|----------|-------|
| 1 | Wireless Mouse | Electronics | 100 | 19.99 |
| 2 | HDMI Cable | Electronics | 50 | 9.99 |
| 3 | Leather Sofa | Furniture | 15 | 599.99 |
| 4 | USB Flash Drive | Electronics | 75 | 14.99 |
| 5 | Office Desk | Furniture | 25 | 199.99 |
| 6 | Gaming Console | Electronics | 20 | 299.99 |

Select all columns for products that are either:

- `Electronics` with a price below 150, or
- `Furniture` with a quantity above 20.

### 2. Online Retailer: Three Cheapest Electronics

| product_id | name | category | quantity | price |
|------------|------|----------|----------|-------|
| 1 | Laptop | Electronics | 10 | 799.99 |
| 2 | Smartphone | Electronics | 20 | 599.99 |
| 3 | LED TV | Electronics | 5 | 499.99 |
| 4 | Wireless Headphones | Electronics | 15 | 149.99 |
| 5 | Gaming Console | Electronics | 8 | 349.99 |

Select all columns for `Electronics`, ordered by price (ascending), limited to 3 rows.
