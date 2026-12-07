# Data Manipulation Language (DML)

DML is used to query and modify the data in a database.

| Command | Description |
|---------|-------------|
| SELECT | Retrieve data from a table |
| INSERT | Add new data |
| UPDATE | Modify existing data |
| DELETE | Remove data |

## SELECT with Filtering and Sorting

```sql
SELECT column1, column2, ...
FROM table_name
WHERE condition
ORDER BY column_name [ASC | DESC];
```

**Example table: `employees`**

| emp_id | name | department | salary |
|--------|------|------------|--------|
| 101 | Amit | HR | 40000 |
| 102 | Neha | IT | 55000 |
| 103 | Raj | IT | 60000 |
| 104 | Divya | Sales | 45000 |

### WHERE

Filters the rows that satisfy a condition.

```sql
SELECT name, department, salary
FROM employees
WHERE department = 'IT';
```

| name | department | salary |
|------|------------|--------|
| Neha | IT | 55000 |
| Raj | IT | 60000 |

### ORDER BY

Sorts the result: `ASC` for ascending (default), `DESC` for descending.

```sql
SELECT name, department, salary
FROM employees
ORDER BY salary DESC;
```

| name | department | salary |
|------|------------|--------|
| Raj | IT | 60000 |
| Neha | IT | 55000 |
| Divya | Sales | 45000 |
| Amit | HR | 40000 |

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | Insert passengers | [dml_01_insert_customers.sql](dml_01_insert_customers.sql) |
| 2 | Insert with DEFAULT | [dml_02_insert_products.sql](dml_02_insert_products.sql) |
| 3 | Update stock | [dml_03_update_stock.sql](dml_03_update_stock.sql) |
| 4 | Insert or update (upsert) | [dml_04_upsert_customers.sql](dml_04_upsert_customers.sql) |

### 1. Flight Booking: Insert Passengers

**Schema:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255), `email` VARCHAR(255), `address` TEXT, `phone_number` VARCHAR(50)

| customer_id | name | email | address | phone_number |
|-------------|------|-------|---------|--------------|
| 1 | John Doe | johndoe@email.com | 123 Apple St | 123-456-7890 |
| 2 | Jane Smith | janesmith@email.com | 456 Orange Ave | 234-567-8901 |
| 3 | Bob Johnson | bobj@email.com | 789 Banana Rd | 345-678-9012 |
| 4 | Alice Brown | alice@email.com | 321 Cherry Blvd | 456-789-0123 |

**Expected output:** `INSERT 0 4`

### 2. Retail Store: Insert Products

**Schema:** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `category` VARCHAR(100), `price` NUMERIC(10,2) NOT NULL, `description` TEXT, `stock_quantity` INTEGER DEFAULT 50

Insert the products using the default value for `stock_quantity`.

| product_id | name | category | price | description | stock_quantity |
|------------|------|----------|-------|-------------|----------------|
| 1 | Smartphone | Electronics | 999.99 | High-end smartphone | DEFAULT |
| 2 | T-shirt | Clothing | 19.99 | Cotton t-shirt | DEFAULT |
| 3 | Backpack | Accessories | 49.99 | Durable backpack | DEFAULT |
| 4 | Headphones | Electronics | 59.99 | Noise-cancelling | DEFAULT |
| 5 | Coffee Mug | Homeware | 8.99 | Ceramic mug | DEFAULT |

**Expected output:** `INSERT 0 5`, with `stock_quantity` equal to 50 in every row.

### 3. E-commerce: Update Stock

**Schema:** `product_id` SERIAL PRIMARY KEY, `name` CHARACTER NOT NULL, `category` CHARACTER, `price` NUMERIC NOT NULL, `description` TEXT, `stock_quantity` INTEGER

| product_id | name | category | price | description | stock_quantity |
|------------|------|----------|-------|-------------|----------------|
| 1 | Smartphone | Electronics | 999.99 | High-end smartphone | 50 |
| 2 | T-shirt | Clothing | 19.99 | Cotton t-shirt | 200 |
| 3 | Backpack | Accessories | 49.99 | Durable backpack | 100 |
| 4 | Headphones | Electronics | 59.99 | Noise-cancelling | 75 |
| 5 | Coffee Mug | Homeware | 8.99 | Ceramic mug | 150 |

1. Set the stock of the item described as `High-end smartphone` to 70.
2. Set the stock of the item priced at 59.99 to 90.

**Expected output:** `UPDATE 1` for each query.

### 4. CRM: Insert or Update Customers

**Schema:** `customer_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `email` VARCHAR(255) NOT NULL, `address` TEXT, `phone_number` VARCHAR(50)

Write one query: insert the customer if `customer_id` does not exist, otherwise update only the `email`.

| customer_id | name | email | address | phone_number |
|-------------|------|-------|---------|--------------|
| 1 | John Doe | johndoe@updated.com | 123 Apple St | 123-456-7890 |
| 2 | Jane Smith | janesmith@updated.com | 456 Orange Ave | 234-567-8901 |
| 3 | Bob Johnson | bobj@updated.com | 789 Banana Rd | 345-678-9012 |

**Expected output:** `INSERT 0 3`
