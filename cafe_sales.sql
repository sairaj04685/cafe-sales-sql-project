-- ============================================================
-- CAFE SALES ANALYSIS PROJECT
-- Database: cafe_sales
-- Tool: MySQL / MySQL Workbench
-- Author: Sairaj
-- ============================================================


-- ============================================================
-- 1. CREATE DATABASE
-- ============================================================

DROP DATABASE IF EXISTS cafe_sales;

CREATE DATABASE cafe_sales;

USE cafe_sales;


-- ============================================================
-- 2. CHECK DATABASE
-- ============================================================

SHOW DATABASES;


-- ============================================================
-- 3. CREATE PRODUCTS TABLE
-- ============================================================

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);


-- ============================================================
-- 4. INSERT PRODUCTS
-- ============================================================

INSERT INTO products
(product_id, product_name, category, price)
VALUES
(1, 'Coffee', 'Beverage', 80.00),
(2, 'Tea', 'Beverage', 50.00),
(3, 'Sandwich', 'Food', 120.00),
(4, 'Burger', 'Food', 150.00),
(5, 'Cake', 'Dessert', 90.00),
(6, 'Cold Coffee', 'Beverage', 110.00);


-- ============================================================
-- 5. VIEW PRODUCTS
-- ============================================================

SELECT *
FROM products;


-- ============================================================
-- 6. CREATE CUSTOMERS TABLE
-- ============================================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    phone VARCHAR(15)
);


-- ============================================================
-- 7. INSERT CUSTOMERS
-- ============================================================

INSERT INTO customers
(customer_id, customer_name, city, phone)
VALUES
(1, 'Rahul Sharma', 'Mumbai', '9876543210'),
(2, 'Priya Patil', 'Pune', '9876543211'),
(3, 'Amit Joshi', 'Navi Mumbai', '9876543212'),
(4, 'Sneha More', 'Thane', '9876543213'),
(5, 'Rohan Shah', 'Mumbai', '9876543214');


-- ============================================================
-- 8. VIEW CUSTOMERS
-- ============================================================

SELECT *
FROM customers;


-- ============================================================
-- 9. CREATE ORDERS TABLE
-- ============================================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- ============================================================
-- 10. INSERT ORDERS
-- ============================================================

INSERT INTO orders
(order_id, customer_id, order_date, total_amount)
VALUES
(101, 1, '2026-08-01', 200.00),
(102, 2, '2026-08-01', 140.00),
(103, 3, '2026-08-02', 300.00),
(104, 1, '2026-08-03', 150.00),
(105, 4, '2026-08-03', 250.00),
(106, 5, '2026-08-04', 190.00),
(107, 2, '2026-08-05', 380.00),
(108, 3, '2026-08-05', 180.00);


-- ============================================================
-- 11. VIEW ORDERS
-- ============================================================

SELECT *
FROM orders;


-- ============================================================
-- 12. CREATE ORDER_ITEMS TABLE
-- ============================================================

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


-- ============================================================
-- 13. INSERT ORDER ITEMS
-- ============================================================

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity)
VALUES
(1, 101, 1, 1),
(2, 101, 3, 1),

(3, 102, 2, 1),
(4, 102, 5, 1),

(5, 103, 4, 2),

(6, 104, 4, 1),

(7, 105, 3, 1),
(8, 105, 1, 1),
(9, 105, 2, 1),

(10, 106, 6, 1),
(11, 106, 1, 1),

(12, 107, 4, 1),
(13, 107, 3, 1),
(14, 107, 6, 1),

(15, 108, 5, 2);


-- ============================================================
-- 14. VIEW ORDER ITEMS
-- ============================================================

SELECT *
FROM order_items;


-- ============================================================
-- 15. DISPLAY ORDERS WITH CUSTOMER NAMES
-- ============================================================

SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.total_amount
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;


-- ============================================================
-- 16. TOTAL REVENUE
-- ============================================================

SELECT
    SUM(total_amount) AS total_revenue
FROM orders;


-- ============================================================
-- 17. TOTAL NUMBER OF ORDERS
-- ============================================================

SELECT
    COUNT(*) AS total_orders
FROM orders;


-- ============================================================
-- 18. AVERAGE ORDER VALUE
-- ============================================================

SELECT
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders;


-- ============================================================
-- 19. HIGHEST ORDER VALUE
-- ============================================================

SELECT
    MAX(total_amount) AS highest_order
FROM orders;


-- ============================================================
-- 20. LOWEST ORDER VALUE
-- ============================================================

SELECT
    MIN(total_amount) AS lowest_order
FROM orders;


-- ============================================================
-- 21. CUSTOMER SPENDING ANALYSIS
-- ============================================================

SELECT
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


-- ============================================================
-- 22. BEST-SELLING PRODUCTS
-- ============================================================

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;


-- ============================================================
-- 23. PRODUCT REVENUE
-- ============================================================

SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS quantity_sold,
    SUM(oi.quantity * p.price) AS revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC;


-- ============================================================
-- 24. REVENUE BY CATEGORY
-- ============================================================

SELECT
    p.category,
    SUM(oi.quantity * p.price) AS category_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;


-- ============================================================
-- 25. CUSTOMERS FROM MUMBAI
-- ============================================================

SELECT *
FROM customers
WHERE city = 'Mumbai';


-- ============================================================
-- 26. PRODUCTS COSTING MORE THAN ₹100
-- ============================================================

SELECT
    product_name,
    category,
    price
FROM products
WHERE price > 100
ORDER BY price DESC;


-- ============================================================
-- 27. ORDERS ABOVE ₹200
-- ============================================================

SELECT
    order_id,
    customer_id,
    order_date,
    total_amount
FROM orders
WHERE total_amount > 200
ORDER BY total_amount DESC;


-- ============================================================
-- 28. NUMBER OF ORDERS BY CUSTOMER
-- ============================================================

SELECT
    c.customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY number_of_orders DESC;


-- ============================================================
-- 29. DAILY SALES
-- ============================================================

SELECT
    order_date,
    SUM(total_amount) AS daily_sales
FROM orders
GROUP BY order_date
ORDER BY order_date;


-- ============================================================
-- 30. CUSTOMERS WHO SPENT MORE THAN ₹300
-- ============================================================

SELECT
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > 300
ORDER BY total_spent DESC;


-- ============================================================
-- 31. BEVERAGE SALES
-- ============================================================

SELECT
    p.product_name,
    SUM(oi.quantity) AS quantity_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
WHERE p.category = 'Beverage'
GROUP BY p.product_id, p.product_name
ORDER BY quantity_sold DESC;


-- ============================================================
-- 32. COMPLETE ORDER DETAILS
-- ============================================================

SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    p.category,
    p.price,
    oi.quantity,
    (p.price * oi.quantity) AS item_total,
    o.order_date
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
ORDER BY o.order_id;


-- ============================================================
-- END OF CAFE SALES ANALYSIS PROJECT
-- ============================================================