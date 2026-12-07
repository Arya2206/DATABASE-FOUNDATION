-- Update the stock quantity for the item described as "High-end smartphone" to 70 units


-- Update the stock quantity for the item priced at $59.99 to 90 units

-- Task 1: Update the high-end smartphone stock
UPDATE products
SET stock_quantity = 70
WHERE description = 'High-end smartphone';

-- Task 2: Update the product priced at $59.99
UPDATE products
SET stock_quantity = 90
WHERE price = 59.99;

