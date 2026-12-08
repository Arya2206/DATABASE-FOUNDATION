create or replace function update_product_stock_function()
returns trigger as $$
declare
	v_exists boolean;
begin
	select exists(
	select 1
	from products
	where product_id = NEW.product_id
	)into v_exists;
if not v_exists then
	raise exception 'ERROR: Invalid product ID';
	end if;
	update products
	set stock_quantity = stock_quantity - new.quantity
where product_id = new.product_id;
	return new;

end;
$$ language plpgsql;
create trigger update_product_stock
after insert on orders
for each row
execute function update_product_stock_function();
