CREATE OR REPLACE FUNCTION check_stock(quantity INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF quantity <= 0 THEN
        RETURN 'Out of Stock';
    ELSE
        RETURN 'Available';
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION check_stock(quantity INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF quantity <= 0 THEN
        RETURN 'Out of Stock';
    ELSE
        RETURN 'Available';
    END IF;
END;
$$;

