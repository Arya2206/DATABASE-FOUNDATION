# Data Control Language (DCL)

## Introduction

DCL controls **who can access** database objects and **what they can do** with them. PostgreSQL manages users and groups as **roles**.

| Command | Purpose |
|---------|---------|
| GRANT | Gives privileges to a role |
| REVOKE | Takes privileges back |

## GRANT Command

```sql
GRANT privilege ON TABLE table_name TO role_name;
```

| Privilege | Allows |
|-----------|--------|
| SELECT | Reading rows |
| INSERT | Adding rows |
| UPDATE | Modifying rows |
| DELETE | Removing rows |
| ALL PRIVILEGES | Every privilege available on the object |

**Examples**

```sql
GRANT SELECT, INSERT ON TABLE employees TO alice;
GRANT UPDATE (salary) ON employees TO alice;
GRANT SELECT ON employees TO alice WITH GRANT OPTION;
```

`WITH GRANT OPTION` lets the role pass the privilege on to others.

> **Note:** a role also needs `USAGE` on the table's schema to access the table.

## Questions

| # | Topic | Solution |
|---|-------|----------|
| 1 | GRANT SELECT | [dcl_01_grant_select.sql](dcl_01_grant_select.sql) |

### 1. Grant SELECT on `products`

The user `john` already exists. Grant him `SELECT` access to the `products` table.

**Schema `products`:** `product_id` SERIAL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `category` VARCHAR(100), `price` NUMERIC(10,2) NOT NULL, `description` TEXT, `stock_quantity` INTEGER

| product_id | name | category | price | description | stock_quantity |
|------------|------|----------|-------|-------------|----------------|
| 1 | Smartphone | Electronics | 999.99 | High-end smartphone | 50 |
| 2 | T-shirt | Clothing | 19.99 | Cotton t-shirt | 200 |
| 3 | Backpack | Accessories | 49.99 | Durable backpack | 100 |
| 4 | Headphones | Electronics | 59.99 | Noise-cancelling | 75 |
| 5 | Coffee Mug | Homeware | 8.99 | Ceramic mug | 150 |

**Expected output:** `john` can query the `products` table.
