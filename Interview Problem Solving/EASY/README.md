# Easy Problem Solving

Interview-style problems using PostgreSQL and PL/pgSQL.

## Key Concepts

**INTERSECT** returns the rows common to two queries, without duplicates.

```sql
SELECT name FROM club_a
INTERSECT
SELECT name FROM club_b;
```

**DISTINCT and LIMIT:** `DISTINCT` removes duplicates and `LIMIT` restricts the number of rows.

```sql
SELECT DISTINCT department
FROM employees
ORDER BY department
LIMIT 2;
```

**GROUP BY and HAVING:** `GROUP BY` forms groups for aggregate functions, and `HAVING` filters those groups.

```sql
SELECT department, COUNT(*) AS total
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;
```

**IF ... ELSE** handles conditions in PL/pgSQL.

```sql
IF marks >= 40 THEN
    result := 'Pass';
ELSE
    result := 'Fail';
END IF;
```

## Questions

| # | Topic | Asked in | Solution |
|---|-------|----------|----------|
| 1 | Common cities | TCS NQT & Digital (2023, 2024) | [ps_01_common_cities.sql](ps_01_common_cities.sql) |
| 2 | Unique categories | Accenture (2024) | [ps_02_unique_categories.sql](ps_02_unique_categories.sql) |
| 3 | Stock status | Tech Mahindra (2023) | [ps_03_stock_status.sql](ps_03_stock_status.sql) |
| 4 | Ice cream discount | Wipro (2023, 2024) | [ps_04_total_price.sql](ps_04_total_price.sql) |
| 5 | Course popularity | Amazon BIE / Data Analyst (2022, 2023) | [ps_05_course_enrollments.sql](ps_05_course_enrollments.sql) |

### 1. Finding Common Cities

Display the cities present in both tables as `city_name`, in ascending order.

**Schema:** `city_a` and `city_b`, each with `city` VARCHAR(50)

| city_a | city_b |
|--------|--------|
| Delhi | Mumbai |
| Mumbai | Kolkata |
| Chennai | Delhi |

**Expected output:** Delhi, Mumbai

### 2. Unique Product Categories

**Schema `product_sales_log`:** `purchase_id` INT, `user_id` INT, `category_name` TEXT

| purchase_id | user_id | category_name |
|-------------|---------|---------------|
| 1 | 501 | Electronics |
| 2 | 502 | Clothing |
| 3 | 503 | Electronics |
| 4 | 504 | Groceries |
| 5 | 505 | Furniture |

Write two queries, both sorted alphabetically:

1. All unique categories as `unique_category`.
2. The first three unique categories as `top_three_categories`.

**Expected output:**

1. Clothing, Electronics, Furniture, Groceries
2. Clothing, Electronics, Furniture

### 3. Product Stock Status

Complete the logic of the given PL/pgSQL function `check_stock`:

| Quantity | Result |
|----------|--------|
| 0 or less | Out of Stock |
| Greater than 0 | Available |

**Test cases:** `check_stock(0)` → `Out of Stock`, `check_stock(25)` → `Available`

### 4. Ice Cream Stall Discount

Create a function `total_price` that accepts the quantity and price per ice cream, and returns the bill after a fixed discount of ₹30.

**Test cases:** `total_price(10, 15)` → 120, `total_price(5, 40)` → 170

### 5. Course Enrollments

**Table `course_enrollments`**

| enrollment_id | student_id | course_name |
|---------------|------------|-------------|
| 1 | 101 | SQL Basics |
| 2 | 102 | Python Fundamentals |
| 3 | 103 | SQL Basics |
| 4 | 104 | Data Structures |
| 5 | 105 | SQL Basics |

Write two queries, both ordered by `student_count` descending:

1. The number of enrollments per course as `student_count`.
2. Only the courses with more than one student.

**Expected output 1**

| course_name | student_count |
|-------------|---------------|
| SQL Basics | 3 |
| Python Fundamentals | 1 |
| Data Structures | 1 |

**Expected output 2**

| course_name | student_count |
|-------------|---------------|
| SQL Basics | 3 |
