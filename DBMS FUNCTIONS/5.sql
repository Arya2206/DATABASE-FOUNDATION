CREATE OR REPLACE FUNCTION update_product_quantity(
    id INT,
    new_quantity INT
)
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE products
    SET quantity_in_stock = new_quantity
    WHERE product_id = id;
END;
$$;




