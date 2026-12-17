
-- Project: Business Data Analysis Using SQL
-- File: 06_joins_and_analysis.sql
-- Purpose: Perform business analysis using SQL JOINs

USE business_analysis;


-- ==========================================
-- 1. INNER JOIN - Customers and Orders
-- ==========================================

-- Display customers with their order details
SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;


-- ==========================================
-- 2. LEFT JOIN - All Customers and Orders
-- ==========================================

-- Display all customers, including those without orders
SELECT
    c.customer_name,
    o.order_id,
    o.order_status
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;


-- ==========================================
-- 3. MULTIPLE JOIN - Complete Order Details
-- ==========================================

-- Display customer, order and product information
SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;


-- ==========================================
-- 4. TOTAL BUSINESS REVENUE
-- ==========================================

-- Calculate revenue from delivered orders
SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';


-- ==========================================
-- 5. TOP 5 CUSTOMERS
-- ==========================================

-- Find the five customers spending the most
SELECT
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;


-- ==========================================
-- 6. BEST-SELLING PRODUCTS
-- ==========================================

-- Find products with the highest quantity sold
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;


-- ==========================================
-- 7. CITY-WISE SALES ANALYSIS
-- ==========================================

-- Calculate delivered sales by customer city
SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS city_revenue
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;


-- ==========================================
-- 8. MONTHLY SALES ANALYSIS
-- ==========================================

-- Calculate monthly delivered revenue
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;


-- ==========================================
-- 9. ORDER STATUS ANALYSIS
-- ==========================================

-- Count orders according to their status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- ==========================================
-- 10. CATEGORY-WISE SALES ANALYSIS
-- ==========================================

-- Calculate delivered revenue by product category
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY category_revenue DESC;
