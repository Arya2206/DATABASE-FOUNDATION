# High Problem Solving

Advanced problems on triggers, stored procedures, full joins, exceptions and subqueries.

## Key Concepts

**Triggers:** a trigger function returns `TRIGGER` and uses `NEW` to read the inserted row. The trigger attaches it to a table event.

**Stored procedures:** run with `CALL` and can execute several statements in order. `CREATE TABLE new_table (LIKE old_table INCLUDING ALL);` copies a table's column structure, defaults, constraints and indexes (not foreign keys).

**FULL OUTER JOIN:** keeps all rows from both sides, filling missing values with NULL.

```sql
SELECT a.col1, b.col2
FROM a
FULL OUTER JOIN b ON a.id = b.a_id;
```

**Exceptions:** `RAISE EXCEPTION` stops execution with an error message.

```sql
IF quantity < 0 THEN
    RAISE EXCEPTION 'Quantity cannot be negative';
END IF;
```

**Correlated subquery:** refers to the current row of the outer query, which is useful for group totals alongside each row.

## Questions

| # | Topic | Asked in | Solution |
|---|-------|----------|----------|
| 1 | Trigger | Accenture Data Engineering (2022, 2024) | [high_01_book_copies.sql](high_01_book_copies.sql) |
| 2 | Stored procedure | - | [high_02_archive_orders.sql](high_02_archive_orders.sql) |
| 3 | FULL OUTER JOIN | Goldman Sachs (2023, 2024, 2025) | [high_03_art_exhibition.sql](high_03_art_exhibition.sql) |
| 4 | Exception handling | Infosys SP & DSE (2023, 2024) | [high_04_check_entry.sql](high_04_check_entry.sql) |
| 5 | Subquery | - | [high_05_reserve_donations.sql](high_05_reserve_donations.sql) |

### 1. Library: Update Available Copies

Create the function `update_book_copies` and the trigger `after_borrow_insert`, so that every insert into `borrow_records` reduces that book's `available_copies` by 1.

| Table | Columns |
|-------|---------|
| `books` | `book_id` INT PRIMARY KEY, `book_name` VARCHAR NOT NULL, `total_copies` INT CHECK (total_copies > 0), `available_copies` INT DEFAULT 0 |
| `borrow_records` | `borrow_id` INT PRIMARY KEY, `book_id` INT REFERENCES `books`, `student` VARCHAR NOT NULL, `borrow_date` DATE |

| book_id | book_name | total_copies | available_copies |
|---------|-----------|--------------|------------------|
| 1 | DBMS | 50 | 30 |
| 2 | Data Structures | 40 | 25 |
| 3 | Algorithms | 60 | 45 |

| borrow_id | book_id | student | borrow_date |
|-----------|---------|---------|-------------|
| 1 | 1 | Arun | 2025-04-20 |
| 2 | 2 | Meena | 2025-04-21 |

**Test**

```sql
INSERT INTO borrow_records (borrow_id, book_id, student, borrow_date)
VALUES (3, 1, 'Ravi', '2025-04-24');
```

**Expected:** `available_copies` of DBMS becomes 29.

### 2. Online Store: Archive Orders

Write the procedure `archive_orders` that, in this order:

1. Creates `completed_orders` with the same structure as `orders`.
2. Copies the `completed` orders into it.
3. Deletes them from `orders`.
4. Increases the `amount` of the remaining orders by 500.

| order_id | customer_name | amount | status |
|----------|---------------|--------|--------|
| 1 | Ravi | 5000 | pending |
| 2 | Sneha | 8000 | completed |
| 3 | Arjun | 3000 | pending |
| 4 | Meena | 10000 | completed |

**Expected after `CALL archive_orders();`**

| Table | Rows (order_id, customer_name, amount, status) |
|-------|------------------------------------------------|
| `orders` | (1, Ravi, 5500, pending), (3, Arjun, 3500, pending) |
| `completed_orders` | (2, Sneha, 8000, completed), (4, Meena, 10000, completed) |

### 3. Art Council: Exhibition Report

Using full outer joins, show `name`, `title` and `location`, including all records from all three tables.

| Table | Columns |
|-------|---------|
| `artists` | `artist_id` INT PRIMARY KEY, `name` VARCHAR(50), `country` VARCHAR(50) |
| `paintings` | `painting_id` INT PRIMARY KEY, `artist_id` INT REFERENCES `artists`, `title` VARCHAR(100) |
| `exhibitions` | `exhibition_id` INT PRIMARY KEY, `painting_id` INT REFERENCES `paintings`, `location` VARCHAR(100) |

| artist_id | name | country |
|-----------|------|---------|
| 1 | Leonardo | Italy |
| 2 | Vincent | France |
| 3 | Frida | Mexico |
| 4 | Pablo | Spain |

| painting_id | artist_id | title |
|-------------|-----------|-------|
| 101 | 1 | Mona Lisa |
| 102 | 2 | Starry Night |
| 103 | NULL | The Lonely Tree |
| 104 | 3 | The Two Fridas |

| exhibition_id | painting_id | location |
|---------------|-------------|----------|
| 201 | 101 | Louvre Museum |
| 202 | 102 | Van Gogh Museum |
| 203 | NULL | Metropolitan Museum |
| 204 | 104 | Mexico City |

**Expected output**

| name | title | location |
|------|-------|----------|
| Leonardo | Mona Lisa | Louvre Museum |
| Vincent | Starry Night | Van Gogh Museum |
| NULL | NULL | Metropolitan Museum |
| Frida | The Two Fridas | Mexico City |
| Pablo | NULL | NULL |
| NULL | The Lonely Tree | NULL |

### 4. Exam Hall Entry

Create the function `check_entry(hour INT)`. A valid hour is from 1 to 24.

| Input | Result |
|-------|--------|
| Valid and 9 or earlier | Returns `Entry Allowed` |
| Valid and after 9 | Raises `Late Entry Not Allowed` |
| Outside 1 to 24 | Raises `Invalid Time Format` |

**Test cases:** `check_entry(9)`, `check_entry(10)`, `check_entry(25)`

Do not type `ERROR:` in the message. PostgreSQL adds it automatically.

### 5. Wildlife Reserves: Donation Report

Using a subquery, show `donation_id`, `reserve_id`, `donor_name`, `amount` and the reserve's total as `total_funds_received`, ordered by `donation_id`.

**Schema `donations`:** `donation_id` SERIAL PRIMARY KEY, `reserve_id` INTEGER NOT NULL, `donor_name` TEXT NOT NULL, `amount` DECIMAL NOT NULL

| donation_id | reserve_id | donor_name | amount | Expected total_funds_received |
|-------------|------------|------------|--------|-------------------------------|
| 1 | 101 | Alice Green | 5000.00 | 7500.00 |
| 2 | 102 | Mark Hill | 3200.00 | 8000.00 |
| 3 | 101 | Sarah White | 2500.00 | 7500.00 |
| 4 | 103 | John Carter | 7000.00 | 7000.00 |
| 5 | 102 | Emma Brown | 4800.00 | 8000.00 |
