-- 🚀 Activity: Customers from New York with Grade > 100
-- Beginner SQL file with SQL operators

-- 1) Create the Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    grade INT
);

-- 2) Insert sample data into Customers
INSERT INTO customers VALUES
(1, 'John Smith', 'New York', 200),
(2, 'Anita Sharma', 'Chicago', 150),
(3, 'Ramesh Gupta', 'New York', 90),
(4, 'Sneha Patel', 'New York', 120),
(5, 'Michael Brown', 'Boston', 180);

-- 3) Fetch all customers
SELECT * FROM customers;

-- 4) Use SQL operators to filter customers
-- Customers from New York AND grade > 100
SELECT customer_id, customer_name, city, grade
FROM customers
WHERE city = 'New York' AND grade > 100;

-- 5) Extra practice with operators:
-- Customers from New York OR grade > 150
SELECT customer_id, customer_name, city, grade
FROM customers
WHERE city = 'New York' OR grade > 150;

-- 6) Customers NOT from New York (<> operator)
SELECT customer_id, customer_name, city, grade
FROM customers
WHERE city <> 'New York';
