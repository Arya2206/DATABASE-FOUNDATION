# DBMS (Database & SQL)

PostgreSQL practice questions. Each solution is in its own `.sql` file.

## Intro to Database

A **database** is an organised collection of data. A **DBMS** (Database Management System) is the software used to store, retrieve and manage it, such as PostgreSQL or MySQL. **SQL** (Structured Query Language) is the language used to work with relational databases, where data is stored in tables of rows and columns.

### Schema and Instance

- **Schema:** the structure of the database (tables, columns, data types, constraints). It changes rarely.
- **Instance:** the data present in the database at a given moment. It changes with every insert, update or delete.

### Creating a Table (Schema Level)

```sql
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype
);
```

### Inserting Data (Instance Level)

```sql
INSERT INTO table_name (column1, column2)
VALUES (value1, value2);
```

Each inserted row becomes part of the current database instance.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Create `workouts` table | [01_create_workouts.sql](01_create_workouts.sql) |
| 2 | Create `movies` table | [02_create_movies.sql](02_create_movies.sql) |
| 3 | Insert a customer | [03_insert_customers.sql](03_insert_customers.sql) |
| 4 | Insert wizards | [04_insert_wizards.sql](04_insert_wizards.sql) |
| 5 | Insert detective cases | [05_insert_cases.sql](05_insert_cases.sql) |

### 1. Fitness Tracker: Create `workouts`

Create a table to store users' daily workouts.

| Column | Data Type | Description |
|--------|-----------|-------------|
| user_id | INT | Unique ID for each user |
| workout_date | DATE | Date of the workout |
| workout_type | VARCHAR(100) | Type of exercise |
| calories_burned | INT | Calories burned |

### 2. Movie Booking: Create `movies`

Create a table to store movies available for booking.

| Column | Data Type | Description |
|--------|-----------|-------------|
| movie_id | INT | Unique ID for each movie |
| movie_name | VARCHAR(100) | Name of the movie |
| language | VARCHAR(50) | Language |
| duration | INT | Duration in minutes |
| release_date | DATE | Release date |

### 3. Customers: Insert One Record

**Schema:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255), `email` VARCHAR(255), `address` VARCHAR(255), `phone_number` VARCHAR(50)

| name | email | address | phone_number |
|------|-------|---------|--------------|
| John Doe | johndoe@email.com | 123 Apple St. | 999-999-999-99 |

**Expected output:** `INSERT 0 1`

### 4. Wizard Academy: Insert Wizards

**Schema:** `wizard_id` INT, `name` VARCHAR(50), `specialty` VARCHAR(100), `wand_material` VARCHAR(50), `power_level` INT

Insert the rows in the same order.

| wizard_id | name | specialty | wand_material | power_level |
|-----------|------|-----------|---------------|-------------|
| 501 | Moonfire | Elemental Magic | Phoenix Feather | 92 |
| 502 | Blackwood | Dark Arts | Dragon Heartstring | 88 |
| 503 | Liora Sunspell | Healing Magic | Unicorn Hair | 95 |
| 504 | Stormbane | Lightning Magic | Thunder Oak | 90 |

**Expected output:** `INSERT 0 4`

### 5. Detective Agency: Insert Cases

**Schema:** `case_id` INT, `detective_name` VARCHAR(50), `case_title` VARCHAR(50), `case_status` VARCHAR(50), `city` VARCHAR(100)

Insert the rows in the same order.

| case_id | detective_name | case_title | case_status | city |
|---------|----------------|------------|-------------|------|
| 1201 | Detective Rowan | The Vanishing Violin | Closed | London |
| 1202 | Detective Frost | The Sapphire Heist | Closed | Paris |
| 1203 | Detective Marcus | Echoes in the Alley | Ongoing | New York |
| 1204 | Detective Quinn | The Phantom Train | Open | Tokyo |

**Expected output:** `INSERT 0 4`
