# SQL Constraints

Defining column names and data types is not enough. The data stored must also be accurate, consistent and meaningful.

A **constraint** is a rule applied to a column, or a group of columns, that restricts what can be stored. Without constraints, a database may hold:

- Duplicate records that should be unique
- Missing information in required fields
- Values in the wrong format or outside a logical range
- References to related data that does not exist
- Conflicting values across columns

## Data Integrity

Data integrity means keeping data accurate, consistent and reliable from creation to deletion. Constraints are the main way a DBMS enforces it.

| Type of Integrity | Ensured By | Description |
|-------------------|------------|-------------|
| Entity | PRIMARY KEY | Each row can be uniquely identified |
| Referential | FOREIGN KEY | Relationships between tables stay valid (no orphan records) |
| Domain | CHECK, DEFAULT, NOT NULL | Column values are valid and within allowed limits |

## Constraints in PostgreSQL

| Constraint | Description |
|------------|-------------|
| NOT NULL | The column cannot be NULL |
| UNIQUE | No duplicate values |
| PRIMARY KEY | Uniquely identifies each row (UNIQUE + NOT NULL) |
| FOREIGN KEY | Links a column to a key in another table |
| CHECK | Values must satisfy a condition |
| DEFAULT | Supplies a value when none is given |

## Syntax

```sql
CREATE TABLE table_name (
    column1 datatype NOT NULL,
    column2 datatype UNIQUE,
    column3 datatype CHECK (condition),
    column4 datatype DEFAULT value
);
```

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | NOT NULL | [con_01_patients.sql](con_01_patients.sql) |
| 2 | UNIQUE | [con_02_subscribers.sql](con_02_subscribers.sql) |
| 3 | CHECK | [con_03_members.sql](con_03_members.sql) |

### 1. CityCare Hospital: Create `patients`

Name and contact number must never be blank. Other details can be added later.

| Column | Data Type | Constraints |
|--------|-----------|-------------|
| patient_id | INT | - |
| patient_name | VARCHAR(100) | NOT NULL |
| contact_number | VARCHAR(15) | NOT NULL |
| age | INT | - |
| address | VARCHAR(255) | - |
| diagnosis | TEXT | - |

### 2. StreamFlix: Create `subscribers`

The database must reject a registration that uses an existing email address.

| Column | Data Type | Constraints |
|--------|-----------|-------------|
| subscriber_id | SERIAL | - |
| name | VARCHAR(100) | NOT NULL |
| email | VARCHAR(100) | UNIQUE |
| phone | VARCHAR(15) | - |
| city | VARCHAR(50) | - |

### 3. HealthHub: Create `members`

Age must be less than 120 and weight must be greater than 0. Invalid data must be rejected.

| Column | Data Type | Constraints |
|--------|-----------|-------------|
| member_id | SERIAL | - |
| name | VARCHAR(100) | NOT NULL |
| age | INT | CHECK (age < 120) |
| weight | DECIMAL(5,2) | CHECK (weight > 0) |
