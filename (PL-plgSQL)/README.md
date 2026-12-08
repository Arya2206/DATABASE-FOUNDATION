# Introduction to PL/pgSQL

## Introduction

**PL/pgSQL** is PostgreSQL's procedural language. It adds variables, conditions, loops and error handling to SQL. It is used to write functions, procedures and triggers, and it can reduce round trips between the application and the server.

## Block Structure and Anonymous DO Blocks

```sql
DO $$
DECLARE
    -- variable declarations (optional)
BEGIN
    -- statements
EXCEPTION
    -- error handling (optional)
    WHEN OTHERS THEN
        RAISE NOTICE 'Error: %', SQLERRM;
END $$;
```

A **DO block** is anonymous: it runs once and is not saved in the database. `$$` marks the start and end of the code.

```sql
DO $$
BEGIN
    RAISE NOTICE 'Hello, PL/pgSQL';
END $$;
```

Here `BEGIN` starts a code block, not a transaction.

## Subblocks

A block can be nested inside another. Labels let the inner block refer to an outer variable with the same name.

```sql
DO $$
<<outer_block>>
DECLARE
    x INT := 10;
BEGIN
    DECLARE
        x INT := 20;
    BEGIN
        RAISE NOTICE 'Inner: %, Outer: %', x, outer_block.x;
    END;
END outer_block $$;
```

Output: `Inner: 20, Outer: 10`

## Variables and Data Types

```sql
variable_name [CONSTANT] data_type [NOT NULL] [:= value];
```

```sql
DO $$
DECLARE
    student_name VARCHAR(50) := 'Aarav';
    marks        INT := 85;
    pi           CONSTANT NUMERIC := 3.14159;
BEGIN
    RAISE NOTICE '% scored %', student_name, marks;
END $$;
```

A variable can copy a column's type with `table.column%TYPE`, or a table's row structure with `table%ROWTYPE`.

## Common Data Types

| Category | Types |
|----------|-------|
| Numeric | SMALLINT, INTEGER, BIGINT, NUMERIC, REAL, DOUBLE PRECISION |
| Character | CHAR(n), VARCHAR(n), TEXT |
| Date and time | DATE, TIME, TIMESTAMP, INTERVAL |
| Boolean | BOOLEAN |
| Advanced | ARRAY, JSON, JSONB, UUID, RECORD (PL/pgSQL placeholder) |

## Data Type Conversion

- **Implicit:** PostgreSQL converts automatically when it is safe, such as INTEGER to NUMERIC.
- **Explicit:** you request the conversion yourself.

## Explicit Conversion Methods

| Method | Example |
|--------|---------|
| `CAST` | `CAST('100' AS INTEGER)` |
| `::` operator | `'2026-01-15'::DATE` |
| `TO_NUMBER` | `TO_NUMBER('1,250.50', '9,999.99')` |
| `TO_DATE` | `TO_DATE('15-01-2026', 'DD-MM-YYYY')` |
| `TO_TIMESTAMP` | `TO_TIMESTAMP('15-01-2026 10:30', 'DD-MM-YYYY HH24:MI')` |
| `TO_CHAR` | `TO_CHAR(CURRENT_DATE, 'DD Mon YYYY')` |

Invalid conversions, such as `'abc'::INTEGER`, raise an error.

## Conversion of Advanced Data Types

```sql
SELECT '{1,2,3}'::INTEGER[];                  -- text to array
SELECT ARRAY[1,2,3]::TEXT;                    -- array to text
SELECT '{"name":"Diya","age":20}'::JSONB;     -- text to JSONB
SELECT ('{"age":20}'::JSONB ->> 'age')::INT;  -- JSON value to integer
SELECT '2 days 3 hours'::INTERVAL;            -- text to interval
SELECT 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11'::UUID;
SELECT 'yes'::BOOLEAN;                        -- true
```
