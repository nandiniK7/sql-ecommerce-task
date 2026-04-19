-- Create Database
CREATE DATABASE ecommerce;
USE ecommerce;

-- Create Tables
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    address TEXT
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    description TEXT
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Insert Data
INSERT INTO customers (name, email, address) VALUES
('Nandini', 'nandini@gmail.com', 'Hyderabad'),
('Rahul', 'rahul@gmail.com', 'Delhi'),
('Ankit', 'ankit@gmail.com', 'Mumbai');

INSERT INTO products (name, price, description) VALUES
('Product A', 100.00, 'Basic product'),
('Product B', 200.00, 'Advanced product'),
('Product C', 300.00, 'Premium product');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 120.00),
(2, CURDATE() - INTERVAL 20 DAY, 250.00),
(1, CURDATE() - INTERVAL 40 DAY, 300.00);

-- Query 1
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- Query 2
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.name;

-- Query 3
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- Query 4
ALTER TABLE products
ADD discount DECIMAL(5,2);

-- Query 5
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- Query 7
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- Query 8
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- Normalization
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 1, 1);

-- Query 6
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- Query 10
SELECT AVG(total_amount) AS avg_order_value
FROM orders;
