CREATE OR REPLACE PROCEDURE archive_orders()
LANGUAGE plpgsql
AS $$

BEGIN
    -- Create the archive table if it does not already exist.
    CREATE TABLE IF NOT EXISTS completed_orders
    (LIKE orders INCLUDING ALL);

    -- Copy completed orders to the archive.
    INSERT INTO completed_orders
    SELECT *
    FROM orders
    WHERE status = 'completed';

    -- Remove archived orders from the active table.
    DELETE FROM orders
    WHERE status = 'completed';

    -- Increase the amount for the remaining orders.
    UPDATE orders
    SET amount = amount + 500;
END;
$$;
