-- File: customer_analysis.sql

-- 1. Create table for customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    country VARCHAR(50)
);

-- 2. Create table for products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    customer_id INT,
    price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Insert sample data into customers
INSERT INTO customers (customer_id, customer_name, country) VALUES
(1, 'Anita', 'USA'),
(2, 'Anoop', 'India'),
(3, 'Rohan', 'UK'),
(4, 'Arvind', 'Germany'),
(5, 'Simona', 'Italy'),
(6, 'Amol', 'USA');

-- 4. Insert sample data into products
INSERT INTO products (product_id, product_name, customer_id, price, quantity) VALUES
(1, 'Laptop', 1, 1200, 2),
(2, 'Keyboard', 2, 100, 5),
(3, 'Mouse', 3, 50, 10),
(4, 'Monitor', 4, 300, 3),
(5, 'Printer', 5, 200, 1),
(6, 'Tablet', 6, 400, 4);

-- 5. Fetch customer details whose name starts with 'A'
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';

-- 6. Fetch customer details whose name contains 'O' (case-insensitive)
SELECT *
FROM customers
WHERE customer_name LIKE '%o%';

-- 7. Fetch customer and product details with advanced filtering
SELECT 
    c.customer_name,
    c.country,
    p.product_name,
    p.price,
    p.quantity,
    (p.price * p.quantity) AS total_value
FROM 
    customers c
JOIN 
    products p ON c.customer_id = p.customer_id
WHERE 
    c.customer_name LIKE 'A%'     -- starts with A
    OR c.customer_name LIKE '%o%'; -- contains O

-- 8. Aggregate data: total products, total value per customer
SELECT 
    c.customer_name,
    c.country,
    COUNT(p.product_id) AS total_products,
    SUM(p.price * p.quantity) AS total_purchase_value,
    AVG(p.price) AS average_price
FROM 
    customers c
JOIN 
    products p ON c.customer_id = p.customer_id
WHERE 
    c.customer_name LIKE 'A%' 
    OR c.customer_name LIKE '%o%'
GROUP BY 
    c.customer_name, c.country
ORDER BY 
    total_purchase_value DESC;
