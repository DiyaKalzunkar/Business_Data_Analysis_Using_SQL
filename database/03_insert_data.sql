
-- Project: Business Data Analysis Using SQL
-- File: 03_insert_data.sql
-- Purpose: Insert sample business records
-- Note: Run this script only once on an empty database.

USE business_analysis;

-- 1. Insert Customers
INSERT INTO customers
(customer_name, email, city, registration_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Mumbai', '2025-01-10'),
('Priya Patil', 'priya@gmail.com', 'Pune', '2025-01-15'),
('Amit Joshi', 'amit@gmail.com', 'Ratnagiri', '2025-02-01'),
('Sneha Kulkarni', 'sneha@gmail.com', 'Nashik', '2025-02-10'),
('Rohan Desai', 'rohan@gmail.com', 'Mumbai', '2025-03-05'),
('Neha Shah', 'neha@gmail.com', 'Pune', '2025-03-12'),
('Karan Mehta', 'karan@gmail.com', 'Thane', '2025-04-01'),
('Pooja More', 'pooja@gmail.com', 'Ratnagiri', '2025-04-15'),
('Aditya Pawar', 'aditya@gmail.com', 'Kolhapur', '2025-05-01'),
('Anjali Rao', 'anjali@gmail.com', 'Nashik', '2025-05-20');

-- 2. Insert Products
INSERT INTO products
(product_name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Smartphone', 'Electronics', 20000, 25),
('Headphones', 'Accessories', 1500, 50),
('Keyboard', 'Accessories', 800, 40),
('Mouse', 'Accessories', 500, 60),
('Office Chair', 'Furniture', 7500, 15),
('Desk', 'Furniture', 12000, 10),
('Monitor', 'Electronics', 15000, 20),
('Printer', 'Electronics', 9000, 12),
('Notebook', 'Stationery', 100, 200);

-- 3. Insert Orders
INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-20', 'Delivered'),
(2, '2025-01-22', 'Delivered'),
(3, '2025-02-05', 'Delivered'),
(4, '2025-02-15', 'Pending'),
(5, '2025-03-10', 'Delivered'),
(6, '2025-03-18', 'Cancelled'),
(7, '2025-04-05', 'Delivered'),
(8, '2025-04-20', 'Delivered'),
(9, '2025-05-05', 'Pending'),
(10, '2025-05-25', 'Delivered'),
(1, '2025-06-01', 'Delivered'),
(2, '2025-06-10', 'Delivered'),
(3, '2025-06-15', 'Delivered'),
(5, '2025-06-20', 'Pending'),
(7, '2025-06-25', 'Delivered');

-- 4. Insert Order Items
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 1500),
(2, 2, 1, 20000),
(2, 5, 2, 500),
(3, 4, 2, 800),
(3, 10, 5, 100),
(4, 6, 1, 7500),
(5, 8, 2, 15000),
(5, 3, 1, 1500),
(6, 2, 1, 20000),
(7, 7, 1, 12000),
(7, 5, 2, 500),
(8, 9, 1, 9000),
(8, 10, 10, 100),
(9, 1, 1, 55000),
(10, 3, 3, 1500),
(11, 2, 2, 20000),
(12, 8, 1, 15000),
(13, 6, 2, 7500),
(14, 4, 3, 800),
(15, 1, 1, 55000);

-- 5. Verify inserted records
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_products FROM products;
SELECT COUNT(*) AS total_orders FROM orders;
SELECT COUNT(*) AS total_order_items FROM order_items;
