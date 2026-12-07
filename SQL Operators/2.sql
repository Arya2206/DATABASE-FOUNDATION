select
	product_id,
	name,
	category,
	quantity,
	price
from
	products
where
	category = 'Electronics'
order by
	price ASC 
limit 3;
