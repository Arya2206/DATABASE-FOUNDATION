-- Type SQL here
create table customer_orders(
	order_id INTEGER generated always as identity,
	customer_id INTEGER,
	order_date DATE,
	total_amount NUMERIC(10,2),
	status VARCHAR(100)
);
