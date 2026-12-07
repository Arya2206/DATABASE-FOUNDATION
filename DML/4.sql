INSERT INTO customers (customer_id, name, email, address, phone_number)
VALUES
  (1, 'John Doe', 'johndoe@updated.com', '123 Apple St', '123-456-7890'),
  (2, 'Jane Smith', 'janesmith@updated.com', '456 Orange Ave', '234-567-8901'),
  (3, 'Bob Johnson', 'bobj@updated.com', '789 Banana Rd', '345-678-9012')
ON CONFLICT (customer_id)
DO UPDATE SET email = EXCLUDED.email;

