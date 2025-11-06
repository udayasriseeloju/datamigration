CREATE DATABASE new_db;
USE new_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE customer_contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    phone VARCHAR(20),
    address VARCHAR(255),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE DATABASE old_db;
USE old_db;

CREATE TABLE old_customers (
    customer_id INT,
    full_name VARCHAR(100),
    address VARCHAR(255),
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- Insert sample legacy data
INSERT INTO old_customers (customer_id, full_name, address, phone, email)
VALUES
(1, 'Akanksha B', 'Hyderabad, Telangana', '9876543210', 'akanksha@mail.com'),
(2, 'Rahul Sharma', 'Pune, Maharashtra', '9988776655', 'rahul@mail.com'),
(3, 'Sneha Reddy', 'Chennai, Tamil Nadu', '9090909090', 'sneha@mail.com');

INSERT INTO new_db.customers (customer_id, name, email)
SELECT customer_id, full_name AS name, email
FROM old_db.old_customers;

INSERT INTO new_db.customer_contacts (customer_id, phone, address)
SELECT customer_id, phone, address
FROM old_db.old_customers;

SELECT * FROM new_db.customers;
SELECT * FROM new_db.customer_contacts;