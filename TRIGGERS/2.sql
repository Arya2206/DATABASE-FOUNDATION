-- Replace the existing trigger function
CREATE OR REPLACE FUNCTION update_email_log_function()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO logs (message, date_insert)
    VALUES (NEW.email, NOW());

    RETURN NEW;
END;
$$;

-- Replace the existing trigger
DROP TRIGGER IF EXISTS update_email_log
ON customers;

CREATE TRIGGER update_email_log
AFTER INSERT ON customers
FOR EACH ROW
EXECUTE FUNCTION update_email_log_function();

