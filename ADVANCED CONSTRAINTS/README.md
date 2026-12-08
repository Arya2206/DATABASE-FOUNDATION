# Advanced Constraints

A **foreign key** links a child table to a parent table. **Referential actions** decide what happens to child rows when the referenced parent row is deleted (`ON DELETE`) or its key is changed (`ON UPDATE`).

```sql
FOREIGN KEY (child_column)
    REFERENCES parent_table (parent_column)
    ON DELETE action
    ON UPDATE action
```

## Referential Actions

| Action | Effect on child rows |
|--------|----------------------|
| CASCADE | Deleted or updated along with the parent |
| SET NULL | The foreign key becomes NULL |
| SET DEFAULT | The foreign key becomes its default value |
| RESTRICT | The parent change is blocked while child rows exist |
| NO ACTION | The default. Also blocks the change, but the check can be deferred if the constraint is deferrable |

## ON DELETE

- **CASCADE:** removing a parent also removes its children.
- **SET NULL:** children are kept but become unassigned. The column must allow NULL.
- **SET DEFAULT:** children move to a default parent.
- **RESTRICT:** a parent with children cannot be deleted.

## ON UPDATE

The same actions apply when the parent's key value changes. For example, `ON UPDATE CASCADE` copies the new value to every child row.

> **Note:** with `SET DEFAULT`, the default value (such as 999) must already exist in the parent table if it is not NULL. Otherwise the delete or update fails.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | ON DELETE CASCADE | [adv_01_tournaments_teams.sql](adv_01_tournaments_teams.sql) |
| 2 | ON DELETE SET NULL | [adv_02_enclosures_caretakers.sql](adv_02_enclosures_caretakers.sql) |
| 3 | ON DELETE SET DEFAULT | [adv_03_departments_employees.sql](adv_03_departments_employees.sql) |
| 4 | ON UPDATE CASCADE | [adv_04_routes_stops.sql](adv_04_routes_stops.sql) |
| 5 | ON UPDATE SET NULL | [adv_05_terminals_counters.sql](adv_05_terminals_counters.sql) |
| 6 | ON UPDATE SET DEFAULT | [adv_06_zones_drivers.sql](adv_06_zones_drivers.sql) |

### 1. SportCity Arena: Tournaments and Teams

When a tournament is cancelled, all its teams must be removed automatically.

| Table | Columns |
|-------|---------|
| `tournaments` | `tournament_id` INT PRIMARY KEY, `name` VARCHAR(100) |
| `teams` | `team_id` SERIAL, `team_name` VARCHAR(100), `tournament_id` INT REFERENCES `tournaments` |

### 2. GreenPark Zoo: Enclosures and Caretakers

When an enclosure is removed, keep the caretakers but clear their assignment.

| Table | Columns |
|-------|---------|
| `enclosures` | `enclosure_id` INT PRIMARY KEY, `name` VARCHAR(100) |
| `caretakers` | `caretaker_id` SERIAL PRIMARY KEY, `caretaker_name` VARCHAR(100), `enclosure_id` INT REFERENCES `enclosures` |

### 3. Departments and Employees

When a department is removed, its employees must move to the default department 999.

| Table | Columns |
|-------|---------|
| `departments` | `dept_id` INT PRIMARY KEY, `dept_name` VARCHAR(100) NOT NULL |
| `employees` | `emp_id` SERIAL PRIMARY KEY, `emp_name` VARCHAR(50) NOT NULL, `dept_id` INT DEFAULT 999 REFERENCES `departments` |

### 4. StarLink Bus Network: Route Renumbering

When a route number changes, all its stops must use the new number.

| Table | Columns |
|-------|---------|
| `routes` | `route_no` INT PRIMARY KEY, `route_name` VARCHAR(100) |
| `stops` | `stop_id` SERIAL PRIMARY KEY, `stop_name` VARCHAR(100), `route_no` INT REFERENCES `routes` |

### 5. SkyPort: Terminals and Counters

When a terminal number changes, clear the assignment of its counters.

| Table | Columns |
|-------|---------|
| `terminals` | `terminal_no` INT PRIMARY KEY, `terminal_name` VARCHAR(100) |
| `counters` | `counter_id` SERIAL PRIMARY KEY, `counter_name` VARCHAR(100), `terminal_no` INT REFERENCES `terminals` |

### 6. CityRide: Zones and Drivers

When a zone number changes, move its drivers to the unassigned zone 999.

| Table | Columns |
|-------|---------|
| `zones` | `zone_no` INT PRIMARY KEY, `zone_name` VARCHAR(100) |
| `drivers` | `driver_id` SERIAL PRIMARY KEY, `driver_name` VARCHAR(100), `zone_no` INT DEFAULT 999 REFERENCES `zones` |
