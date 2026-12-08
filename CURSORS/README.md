# Cursors in DBMS

## Cursors in PL/pgSQL

A **cursor** points into the result of a query and lets you process it one row (or a few rows) at a time, instead of all at once.

## Types of Cursors

| Type | Description |
|------|-------------|
| Implicit | Handled automatically, such as in a `FOR row IN SELECT ...` loop |
| Explicit | Declared and controlled by the programmer |
| Parameterized | An explicit cursor that accepts arguments |

## Explicit Cursor

Steps: **DECLARE → OPEN → FETCH → CLOSE**

```sql
DO $$
DECLARE
    emp_cursor CURSOR FOR SELECT name, salary FROM employees;
    emp RECORD;
BEGIN
    OPEN emp_cursor;
    LOOP
        FETCH emp_cursor INTO emp;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE '%: %', emp.name, emp.salary;
    END LOOP;
    CLOSE emp_cursor;
END $$;
```

## EXIT WHEN NOT FOUND

`FOUND` becomes false when `FETCH` returns no row. `EXIT WHEN NOT FOUND` then ends the loop. Place it immediately after `FETCH`.

## RECORD

`RECORD` is a placeholder variable with no fixed structure. It takes the shape of the row assigned to it, and its fields are read as `record.column`.

## Parameterized Cursor

```sql
DO $$
DECLARE
    dept_cursor CURSOR (p_dept VARCHAR) FOR
        SELECT name FROM employees WHERE department = p_dept;
    emp RECORD;
BEGIN
    OPEN dept_cursor('IT');
    LOOP
        FETCH dept_cursor INTO emp;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE '%', emp.name;
    END LOOP;
    CLOSE dept_cursor;
END $$;
```

## Cursors Inside Functions and Procedures

Cursors can be declared in `DO` blocks, functions and procedures in the same way. This is useful when each row needs its own processing. For simple bulk changes, a single SQL statement is usually faster.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Cursor inside a function | [cur_01_update_salaries.sql](cur_01_update_salaries.sql) |

### 1. HR System: Increment Salaries by Department

Create a function that:

- Accepts a department name and an increment percentage.
- Uses a cursor to fetch the employees of that department.
- Uses a `RECORD` variable to read each row.
- Updates each salary by the percentage, using `employee_id`.

```sql
CREATE OR REPLACE FUNCTION update_employee_salaries_by_department(
    dept_name VARCHAR,
    increment_percentage NUMERIC
) RETURNS VOID AS $$
-- function body
$$ LANGUAGE plpgsql;
```

**Schema `employees`:** `employee_id` SERIAL PRIMARY KEY, `employee_name` VARCHAR(255), `department` VARCHAR(255), `salary` NUMERIC(10,2)

| employee_id | employee_name | department | salary |
|-------------|---------------|------------|--------|
| 1 | Alice Smith | Sales | 55000.00 |
| 2 | Bob Johnson | Sales | 60000.00 |
| 3 | Carol Miller | Engineering | 72000.00 |
| 4 | Dave Brown | HR | 50000.00 |
| 5 | Eva null | Engineering | 68000.00 |
