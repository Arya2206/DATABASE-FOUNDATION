-- Type SQL here 
 CREATE OR REPLACE FUNCTION get_total_order_amount(    customer_email VARCHAR
)
RETURNS DECIMAL(10, 2)
LANGUAGE plpgsql
AS $$
DECLARE
    total_amount DECIMAL(10, 2);
BEGIN
    SELECT COALESCE(SUM(o.amount), 0.00)
    INTO total_amount
    FROM customers AS c
    LEFT JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE c.email = customer_email;

    RETURN total_amount;
END;
$$;
