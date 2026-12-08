# Medium Problem Solving

Interview-style problems on joins, subqueries, normalization and cursors.

## Key Concepts

**Combining joins:** an `INNER JOIN` keeps only matching rows. A following `LEFT JOIN` keeps all of those rows, even without a further match.

```sql
SELECT a.col1, b.col2, c.col3
FROM a
INNER JOIN b ON b.a_id = a.a_id
LEFT JOIN c ON c.b_id = b.b_id;
```

**Subquery with IN:** the inner query produces a list that the outer query filters on.

```sql
SELECT name FROM students
WHERE dept_id IN (SELECT dept_id FROM departments WHERE dept_name = 'Civil');
```

**Second Normal Form (2NF):** a table is in 2NF if it is in 1NF and no non-key column depends on only part of a candidate key. Such partial dependencies are removed by splitting the table.

**Cursor FOR loop:** opens, fetches and closes the cursor automatically.

```sql
FOR rec IN cursor_name LOOP
    -- use rec.column_name
END LOOP;
```

## Questions

| # | Topic | Asked in | Solution |
|---|-------|----------|----------|
| 1 | INNER and LEFT JOIN | Capgemini (2023, 2024) | [med_01_project_reviews.sql](med_01_project_reviews.sql) |
| 2 | Subquery | Cognizant GenC Next (2023, 2025) | [med_02_top_players.sql](med_02_top_players.sql) |
| 3 | Normalization (2NF) | Tech Mahindra (2023, 2024) | [med_03_normalize_violations.sql](med_03_normalize_violations.sql) |
| 4 | Cursor FOR loop | Wipro GET (2023, 2024) | [med_04_student_grades.sql](med_04_student_grades.sql) |

### 1. Employee Project Report

Show `employee_name`, `project_name` and `review_score`. Include only employees with projects, and include projects without reviews. Use an inner join between `employees` and `projects`, then a left join with `performance_reviews`.

| Table | Columns |
|-------|---------|
| `employees` | `employee_id` INT PRIMARY KEY, `employee_name` VARCHAR(100) NOT NULL, `department` VARCHAR(50) |
| `projects` | `project_id` INT PRIMARY KEY, `employee_id` INT REFERENCES `employees`, `project_name` VARCHAR(100) NOT NULL |
| `performance_reviews` | `review_id` INT PRIMARY KEY, `project_id` INT REFERENCES `projects`, `review_score` INT |

| employee_id | employee_name | department |
|-------------|---------------|------------|
| 1 | Aisha Khan | IT |
| 2 | Rahul Mehta | Finance |
| 3 | Sneha Iyer | HR |

| project_id | employee_id | project_name |
|------------|-------------|--------------|
| 101 | 1 | Cloud Migration |
| 102 | 2 | Budget Planning |
| 103 | 1 | AI Deployment |

| review_id | project_id | review_score |
|-----------|------------|--------------|
| 201 | 101 | 85 |
| 202 | 102 | 90 |

**Expected output**

| employee_name | project_name | review_score |
|---------------|--------------|--------------|
| Aisha Khan | Cloud Migration | 85 |
| Rahul Mehta | Budget Planning | 90 |
| Aisha Khan | AI Deployment | NULL |

### 2. Top Scoring Players

Using a subquery, retrieve `player_id` and `player_name` of players with a score above 3000, ordered by `player_id`.

| Table | Columns |
|-------|---------|
| `players` | `player_id` INT PRIMARY KEY, `player_name` VARCHAR(100), `clan_name` VARCHAR(100) |
| `scores` | `player_id` INT REFERENCES `players`, `score` INT |

| player_id | player_name | clan_name | score |
|-----------|-------------|-----------|-------|
| 1 | RogueX | Shadow Hunters | 2800 |
| 2 | Blaze | Shadow Hunters | 3100 |
| 3 | Viper | Storm Bringers | 3200 |
| 4 | Nova | Fire Wolves | 2500 |
| 5 | Ghost | Shadow Hunters | 2900 |
| 6 | Titan | Steel Legion | 3000 |

(`score` comes from the `scores` table.)

**Expected output:** (2, Blaze), (3, Viper)

### 3. Traffic Violations: Normalize to 2NF

```sql
CREATE TABLE traffic_violations (
    vehicle_id INT,
    vehicle_owner VARCHAR(100),
    vehicle_type VARCHAR(50),
    officer_id INT,
    officer_name VARCHAR(100),
    officer_station VARCHAR(100),
    violation_date DATE,
    fine_amount DECIMAL(8,2),
    violation_status VARCHAR(20),
    PRIMARY KEY (vehicle_id, officer_id)
);
```

| vehicle_id | vehicle_owner | vehicle_type | officer_id | officer_name | officer_station | violation_date | fine_amount | violation_status |
|---|---|---|---|---|---|---|---|---|
| 101 | Raj Kumar | Car | 501 | Officer_A | Central Station | 2024-01-10 | 1500.00 | Paid |
| 101 | Raj Kumar | Car | 502 | Officer_B | North Station | 2024-02-15 | 2000.00 | Pending |
| 102 | Anjali Mehta | Bike | 501 | Officer_A | Central Station | 2024-03-05 | 500.00 | Paid |
| 103 | Vikram Singh | Truck | 503 | Officer_C | East Station | 2024-04-01 | 3000.00 | Pending |

**Functional dependencies**

- `vehicle_id` → `vehicle_owner`, `vehicle_type`
- `officer_id` → `officer_name`, `officer_station`
- (`vehicle_id`, `officer_id`) → `violation_date`, `fine_amount`, `violation_status`

Decompose into `vehicles`, `officers` and `violations`, using the same column names and data types, with suitable primary and foreign keys and no loss of data.

### 4. Student Grades

Complete the function `calculate_student_grades()` using a cursor FOR loop and a record variable, updating each grade by `student_id`.

**Schema `students`:** `student_id` SERIAL PRIMARY KEY, `student_name` VARCHAR(255), `marks` NUMERIC(5,2), `grade` VARCHAR(2)

| Marks | Grade |
|-------|-------|
| 90 and above | A |
| 80 to below 90 | B |
| 70 to below 80 | C |
| 60 to below 70 | D |
| Below 60 | F |

| student_id | student_name | marks | Expected grade |
|------------|--------------|-------|----------------|
| 1 | John Paul | 92.00 | A |
| 2 | Alice Brown | 79.00 | C |
| 3 | Michael Davis | 58.00 | F |
| 4 | Sarah Wilson | 83.00 | B |
