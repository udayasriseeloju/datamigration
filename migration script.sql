INSERT INTO new_db.customers (customer_id, name, email)
SELECT customer_id, full_name AS name, email
FROM old_db.old_customers;

INSERT INTO new_db.customer_contacts (customer_id, phone, address)
SELECT customer_id, phone, address
FROM old_db.old_customers;



