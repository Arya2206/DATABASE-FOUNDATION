select
	product_id,
	name,
	category,
	quantity,
	price
from
	products
where
	(category = 'Electronics' and price < 150)
	or
	(category = 'Furniture' and quantity > 20);
