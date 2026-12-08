/* Write your code here...*/
    
CREATE OR REPLACE FUNCTION check_entry(hour INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF hour IS NULL OR hour < 1 OR hour > 24 THEN
        RAISE EXCEPTION 'Invalid Time Format';
    ELSIF hour <= 9 THEN
        RETURN 'Entry Allowed';
    ELSE
        RAISE EXCEPTION 'Late Entry Not Allowed';
    END IF;
END;
$$;

