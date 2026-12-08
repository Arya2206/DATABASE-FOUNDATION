create or replace function calculate_average_price(category_name varchar)
returns int as $$
declare
	avg_price int;
begin
	select avg(price)
	into avg_price
	from products
	where category = category_name;
	return avg_price;
end;
$$ language plpgsql;
