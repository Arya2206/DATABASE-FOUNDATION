# Subqueries

A **subquery** (nested query) is a `SELECT` statement written inside another SQL statement. The outer query uses its result. It can appear in the `SELECT`, `FROM`, `WHERE` or `HAVING` clause.

```sql
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
```

## Types of Subqueries

| Type | Returns / Behaviour | Common Operators |
|------|---------------------|------------------|
| Single-row | One value | `=`, `>`, `<` |
| Multi-row | Several rows | `IN`, `ANY`, `ALL` |
| Correlated | Depends on the current outer row | `EXISTS`, `=` |

## Multi-row Subquery

Returns more than one row, so it needs an operator that accepts a list.

```sql
SELECT name
FROM employees
WHERE department IN (
    SELECT department FROM employees WHERE salary > 50000
);
```

## Correlated Subquery

Refers to a column of the outer query. Logically, it is evaluated once for each outer row.

```sql
SELECT e.name, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(salary) FROM employees
    WHERE department = e.department
);
```

## EXISTS

`EXISTS` is true if the subquery returns at least one row.

```sql
SELECT d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1 FROM students s WHERE s.dept_id = d.dept_id
);
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Correlated subquery in SELECT | [sub_01_customer_average.sql](sub_01_customer_average.sql) |
| 2 | EXISTS | [sub_02_customers_with_orders.sql](sub_02_customers_with_orders.sql) |

### 1. E-commerce: Average Order Amount per Customer

For each order, show `order_id`, `customer_id`, `total_amount` and `customer_avg_order_amount` (that customer's average across all orders), using a subquery.

**Schema `orders`:** `order_id` SERIAL PRIMARY KEY, `customer_id` INTEGER NOT NULL, `order_date` DATE NOT NULL, `total_amount` DECIMAL NOT NULL

| order_id | customer_id | order_date | total_amount |
|----------|-------------|------------|--------------|
| 1 | 101 | 2023-01-15 | 75.99 |
| 2 | 102 | 2023-01-16 | 59.99 |
| 3 | 101 | 2023-01-18 | 42.99 |
| 4 | 103 | 2023-01-19 | 120.50 |
| 5 | 102 | 2023-01-21 | 35.99 |

**Expected output**

| order_id | customer_id | total_amount | customer_avg_order_amount |
|----------|-------------|--------------|---------------------------|
| 1 | 101 | 75.99 | 59.49 |
| 2 | 102 | 59.99 | 47.99 |
| 3 | 101 | 42.99 | 59.49 |
| 4 | 103 | 120.50 | 120.50 |
| 5 | 102 | 35.99 | 47.99 |

### 2. CodeTantra: Customers with Orders

List the names of customers who have placed at least one order, using `EXISTS`.

**Schema `customers`:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL

**Schema `orders`:** `order_id` SERIAL PRIMARY KEY, `customer_id` INTEGER NOT NULL REFERENCES `customers(customer_id)`, `order_date` DATE NOT NULL

| customer_id | name |
|-------------|------|
| 1 | John Smith |
| 2 | Jane Doe |
| 3 | Michael Brown |
| 4 | Emily Davis |

| order_id | customer_id | order_date |
|----------|-------------|------------|
| 1 | 1 | 2023-01-15 |
| 2 | 2 | 2023-01-20 |
| 3 | 1 | 2023-02-05 |
| 4 | 3 | 2023-02-10 |
| 5 | 2 | 2023-03-01 |

**Expected output:** John Smith, Jane Doe, Michael Brown
