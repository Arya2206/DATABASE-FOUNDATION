create view product_view as
select
	name,
	category,
	price,
	description,
	stock_quantity
from
	products;
