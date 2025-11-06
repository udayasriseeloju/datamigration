# datamigration
Data Migration Between Two Databases
What I Built
I developed a SQL-based data migration system that transfers data from a legacy (denormalized) database structure to a new normalized database schema. The main goal was to ensure that all existing customer data from the old system is accurately moved into the new structure without data loss or duplication.

Project Components:
Old Database (old_db)

Table: old_customers Stores customer details (name, phone, address, email) in a single table.

New Database (new_db)

Table 1: customers — contains general customer information.

Table 2: customer_contacts — contains contact details (phone, address) linked to customers through a foreign key.

Migration Scripts

SQL queries to transfer data from the old table to new normalized tables.

Verification Queries

Used to check record counts and ensure data integrity after migration.

Why I Built It
The legacy database had data redundancy and poor normalization, which caused:

Repeated data for customers with multiple contacts.

Difficulty in maintaining or updating records.

Lack of relational integrity.

To improve performance and maintainability, I designed a normalized relational model (up to 3rd Normal Form).

Goals Achieved:
Removed redundant and repetitive data.

Maintained referential integrity using foreign keys.

Improved database structure for scalability and efficiency.

Ensured accurate data transfer between databases.

How I Built It
Step 1: Created the Old Database

CREATE DATABASE old_db;

USE old_db;

CREATE TABLE old_customers (

customer_id INT,

full_name VARCHAR(100),

address VARCHAR(255),

phone VARCHAR(20),

email VARCHAR(100)
);

INSERT INTO old_customers VALUES

(1, 'Akanksha B', 'Hyderabad, Telangana', '9876543210', 'akanksha@mail.com'),

(2, 'Rahul Sharma', 'Pune, Maharashtra', '9988776655', 'rahul@mail.com'),

(3, 'Sneha Reddy', 'Chennai, Tamil Nadu', '9090909090', 'sneha@mail.com');

Step 2: Created the New Normalized Database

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

Step 3: Wrote Migration Queries

INSERT INTO new_db.customers (customer_id, name, email)

SELECT customer_id, full_name, email

FROM old_db.old_customers;

INSERT INTO new_db.customer_contacts (customer_id, phone, address)

SELECT customer_id, phone, address

FROM old_db.old_customers;

Step 4: Verified Data Integrity

SELECT COUNT(*) FROM old_db.old_customers;

SELECT COUNT(*) FROM new_db.customers;

SELECT COUNT(*) FROM new_db.customer_contacts;

Tools & Technologies Used
Database: MySQL Workbench

Language: SQL
Diagram Tool: Draw.io / dbdiagram.io
![data1](https://github.com/user-attachments/assets/bfa8417d-99af-44b5-9bca-792e895c5fe8)
![datamig](https://github.com/user-attachments/assets/19bd3128-8afc-4b50-90cb-7abf24564a14)



