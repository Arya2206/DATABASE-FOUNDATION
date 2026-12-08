select
	o1.order_id,
	o1.customer_id,
	o1.total_amount,
	(
	select avg(o2.total_amount)
	from orders o2
	where o2.customer_id = o1.customer_id
	)as customer_avg_order_amount
from
	orders o1;
