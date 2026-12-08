create or replace procedure archive_old_orders()
language plpgsql as $$
begin
	insert into archived_orders (order_id, user_id, order_date, total)
	select order_id, user_id,order_date,total
	from orders
	where order_date < '2022-01-01';
	delete from orders
	where order_date < '2022-01-01';
end;
$$;
