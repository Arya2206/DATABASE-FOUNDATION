/*Write your code here...*/
CREATE OR REPLACE FUNCTION total_price(
    quantity INT,
    price_per_icecream INT
)
RETURNS INT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN (quantity * price_per_icecream) - 30;
END;
$$;


