select
	p1.product_name as product_name,
	p2.product_name as related_product_name,
	c.category_name
from
	products p1
join
	products p2 on p1.category_id = p2.category_id and p1.product_id <> p2.product_id
join
	categories c on p1.category_id = c.category_id;
