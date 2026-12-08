CREATE OR REPLACE FUNCTION update_book_copies()
RETURNS TRIGGER AS $$
 -- Write your code here..
 BEGIN
    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id;

    RETURN NEW;
END;
 
 
$$ LANGUAGE plpgsql;


CREATE TRIGGER after_borrow_insert
AFTER INSERT ON borrow_records
FOR EACH ROW
EXECUTE FUNCTION update_book_copies();

