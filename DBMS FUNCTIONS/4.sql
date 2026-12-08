CREATE OR REPLACE FUNCTION calculate_shipping_cost(
    order_total NUMERIC,
    shipping_distance NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF order_total >= 1000 AND shipping_distance <= 50 THEN
        RETURN order_total * 0.05;
    ELSIF order_total >= 1000 AND shipping_distance > 50 THEN
        RETURN order_total * 0.10;
    ELSE
        RETURN 50.00;
    END IF;
END;
$$;

