# SQL Joins

In relational databases, data is usually spread across several tables. A **JOIN** combines rows from two tables based on a related column, usually a primary key and foreign key pair.

## Cartesian Product (R × S)

The Cartesian product forms every possible combination of rows from two tables. If R has 3 rows and S has 4, R × S has 12 rows. Most of these are meaningless, so joins keep only the related ones.

## Types of Joins

| Join Type | Returns |
|-----------|---------|
| INNER JOIN | Only rows that match in both tables |
| LEFT OUTER JOIN | All left rows plus matching right rows |
| RIGHT OUTER JOIN | All right rows plus matching left rows |
| FULL OUTER JOIN | All rows from both tables, matched or not |
| NATURAL JOIN | Rows matched automatically on same-named columns |

## Example Tables

**`students`**

| name | dept_id |
|------|---------|
| Aarav | 1 |
| Diya | 2 |
| Kabir | NULL |

**`departments`**

| dept_id | dept_name |
|---------|-----------|
| 1 | Computer Science |
| 2 | Mechanical |
| 3 | Civil |

## INNER JOIN

Keeps only the rows that have a match in both tables.

```sql
SELECT s.name, d.dept_name
FROM students s
INNER JOIN departments d ON s.dept_id = d.dept_id;
```

| name | dept_name |
|------|-----------|
| Aarav | Computer Science |
| Diya | Mechanical |

## LEFT JOIN

Keeps every row of the left table. Missing right-side values become NULL.

```sql
SELECT s.name, d.dept_name
FROM students s
LEFT JOIN departments d ON s.dept_id = d.dept_id;
```

| name | dept_name |
|------|-----------|
| Aarav | Computer Science |
| Diya | Mechanical |
| Kabir | NULL |

## RIGHT JOIN

Keeps every row of the right table. Missing left-side values become NULL.

```sql
SELECT s.name, d.dept_name
FROM students s
RIGHT JOIN departments d ON s.dept_id = d.dept_id;
```

| name | dept_name |
|------|-----------|
| Aarav | Computer Science |
| Diya | Mechanical |
| NULL | Civil |

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | LEFT JOIN | [join_01_books_authors.sql](join_01_books_authors.sql) |
| 2 | RIGHT JOIN | [join_02_dresses_accessories.sql](join_02_dresses_accessories.sql) |
| 3 | Self join | [join_03_related_products.sql](join_03_related_products.sql) |
| 4 | NATURAL JOIN | [join_04_employee_projects.sql](join_04_employee_projects.sql) |

### 1. Bookstore: Books and Authors

List every book with its author, even if the author is unknown.

- **Tables:** `books`, `authors`
- **Join:** LEFT JOIN from `books` to `authors` on `author_id`
- **Output:** `title`, `author_name`

### 2. Fashion Store: Accessories and Dresses

List every accessory with its paired dress, even if there is none.

- **Tables:** `dresses` (left), `accessories` (right)
- **Join:** RIGHT JOIN on `dress_id`
- **Output:** `accessory_name`, `type`, `dress_name`, `color`

### 3. CodeTantra: Related Products

Find pairs of products in the same category, for cross-selling. A product must not be paired with itself.

- **Tables:** `products`, `categories`
- **Output:** `product_name`, `related_product_name`, `category_name`

### 4. CodeTantra: Employees and Projects

Show employees with the projects of their department.

- **Tables:** `employees`, `projects` (common column: `department_id`)
- **Join:** NATURAL JOIN from `employees` to `projects`
- **Output:** `employee_id`, `name`, `department_id`, `project_id`, `project_name`
