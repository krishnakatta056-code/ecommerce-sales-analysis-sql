-- STEP 6: E-COMMERCE BUSINESS ANALYSIS
-- BASIC SQL QUERIES
USE ecommerce_analysis;
SHOW TABLES;
SELECT * FROM customers;
SELECT customer_name, city FROM customers;
SELECT * FROM customers WHERE city = 'Hyderabad';
SELECT * FROM products WHERE price > 5000;

SELECT product_name, category, price
FROM products
ORDER BY price DESC;

SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;

SELECT DISTINCT city
FROM customers;

SELECT *
FROM orders
WHERE status = 'Delivered';

SELECT *
FROM orders
WHERE order_date
BETWEEN '2025-08-01' AND '2025-08-31';

SELECT *
FROM products
WHERE product_name LIKE '%Phone%';

SELECT COUNT(*) AS Total_Customers
FROM customers;

SELECT COUNT(*) AS Total_Products
FROM products;

SELECT ROUND(AVG(price),2) AS Average_Price
FROM products;

SELECT MAX(price) AS Highest_Price
FROM products;

SELECT SUM(stock_quantity) AS Total_Stock
FROM products;

SELECT
    city,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY city
ORDER BY Total_Customers DESC;

SELECT
    category,
    COUNT(*) AS Total_Products
FROM products
GROUP BY category;

SELECT
    category,
    ROUND(AVG(price),2) AS Average_Price
FROM products
GROUP BY category;

SELECT
    status,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY status;

SELECT
    city,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY city
HAVING COUNT(*) > 2;



