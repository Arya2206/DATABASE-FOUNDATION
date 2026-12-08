-- Retrieve all unique categories
SELECT DISTINCT category_name AS unique_category
FROM product_sales_log
ORDER BY category_name ASC;

-- Retrieve the first three unique categories alphabetically
SELECT DISTINCT category_name AS top_three_categories
FROM product_sales_log
ORDER BY category_name ASC
LIMIT 3;

