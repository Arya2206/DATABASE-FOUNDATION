# Data Definition Language (DDL)

DDL consists of SQL commands used to define, modify and manage the structure of a database in PostgreSQL. It deals with the schema (blueprint), such as tables, views, indexes and constraints, rather than editing individual data rows.

## DDL Commands

**1. CREATE:** creates a database or its objects (tables, indexes, views, functions, procedures, triggers).

```sql
CREATE TABLE table_name (...);
```

**2. DROP:** permanently deletes a database object.

```sql
DROP TABLE table_name;
```

**3. ALTER:** modifies the structure of an existing object, such as adding, deleting or changing columns.

```sql
ALTER TABLE table_name ADD COLUMN new_column_name data_type;
```

**4. TRUNCATE:** quickly removes all rows while keeping the table structure. Auto-increment counters are reset only if `RESTART IDENTITY` is specified.

```sql
TRUNCATE TABLE table_name RESTART IDENTITY;
```

**5. COMMENT:** adds a description to a table, column, view or other object.

```sql
COMMENT ON TABLE table_name IS 'This table stores...';
```

**6. RENAME:** renames a table or column. It is used as part of `ALTER`.

```sql
ALTER TABLE table_name RENAME TO new_table_name;
ALTER TABLE table_name RENAME COLUMN old_name TO new_name;
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Create a database | [ddl_01_globelearn.sql](ddl_01_globelearn.sql) |
| 2 | Default values | [ddl_02_employees.sql](ddl_02_employees.sql) |
| 3 | SERIAL | [ddl_03_flights.sql](ddl_03_flights.sql) |
| 4 | Identity column | [ddl_04_customer_orders.sql](ddl_04_customer_orders.sql) |
| 5 | Custom identity | [ddl_05_bookings.sql](ddl_05_bookings.sql) |
| 6 | Alter a table | [ddl_06_reviews.sql](ddl_06_reviews.sql) |
| 7 | Comments | [ddl_07_players.sql](ddl_07_players.sql) |

### 1. GlobeLearn: Create a Database

Using a **single command**, create the database `globelearn_platform`, owned by `lang_admin`, with an encoding that supports international characters.

### 2. CodeTantra: Create `employees`

| Column | Data Type | Default |
|--------|-----------|---------|
| emp_id | INT | - |
| emp_name | VARCHAR(50) | - |
| city | VARCHAR(50) | Delhi |
| salary | NUMERIC(10,2) | 30000 |

### 3. SkyTrack Airlines: Create `flights`

The flight ID must be assigned automatically and increase with each new record.

| Column | Data Type |
|--------|-----------|
| flight_id | SERIAL |
| destination | VARCHAR(100) |
| departure_time | TIME |

### 4. E-commerce: Create `customer_orders`

| Column | Data Type | Constraints |
|--------|-----------|-------------|
| order_id | INTEGER | GENERATED ALWAYS AS IDENTITY |
| customer_id | INTEGER | - |
| order_date | DATE | - |
| total_amount | NUMERIC(10,2) | - |
| status | VARCHAR(100) | - |

**Expected output:** `CREATE TABLE`

### 5. UrbanRide: Create `bookings`

The booking ID starts at 2000 and increases by 2. It is generated automatically, but can be entered manually when importing old records.

| Column | Data Type |
|--------|-----------|
| booking_id | INT (IDENTITY: START 2000, INCREMENT 2) |
| passenger_name | VARCHAR(100) |
| pickup_location | VARCHAR(100) |

### 6. CodeClear: Alter `product_reviews`

**Schema:** `review_id` SERIAL PRIMARY KEY, `product_id` INTEGER, `customer_id` INTEGER, `rating` INTEGER, `comment` TEXT

| review_id | product_id | customer_id | rating | comment |
|-----------|------------|-------------|--------|---------|
| 1 | 1 | 1 | 5 | Excellent smartphone! |
| 2 | 2 | 2 | 4 | Comfortable t-shirt. |
| 3 | 3 | 3 | 3 | Decent backpack. |
| 4 | 4 | 4 | 5 | Great sound quality! |
| 5 | 5 | 5 | 4 | Nice design. |

1. Rename the table to `reviews`.
2. Change `rating` from INTEGER to SMALLINT.
3. Remove the `comment` column.
4. Rename `product_id` to `item_id`.

**Expected output:** `ALTER TABLE`

### 7. GameHub: Document `players`

The table has the columns `player_id`, `name` and `age`. Add these comments:

| Object | Comment |
|--------|---------|
| `players` table | Player's table: Storing details of the players |
| `player_id` | Player's unique identifier |
| `name` | Player's name |
| `age` | Player's age in years |

**Note:** successful `COMMENT ON` statements return no result rows. Remember to escape the apostrophe in SQL as `''`.
