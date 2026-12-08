-- Type SQL here 
CREATE OR REPLACE FUNCTION calculate_discount(
    order_total NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    IF order_total >= 1000 THEN
        RETURN order_total * 0.10;
    ELSIF order_total >= 500 THEN
        RETURN order_total * 0.05;
    ELSE
        RETURN 0.0;
    END IF;
END;
$$;

