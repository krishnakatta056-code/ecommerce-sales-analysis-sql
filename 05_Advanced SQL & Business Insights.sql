USE ecommerce_analysis;
SELECT
    product_id,
    product_name,
    price,
    CASE
        WHEN price >= 10000 THEN 'Expensive'
        WHEN price >= 5000 THEN 'Medium'
        ELSE 'Affordable'
    END AS price_category
FROM products;
SELECT
    order_id,
    customer_id,
    status,
    CASE
        WHEN status = 'Delivered' THEN 'Completed'
        WHEN status = 'Shipped' THEN 'In Progress'
        WHEN status = 'Pending' THEN 'Waiting'
        WHEN status = 'Cancelled' THEN 'Not Completed'
        ELSE 'Unknown'
    END AS order_category
FROM orders;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    CASE
        WHEN COUNT(o.order_id) = 0 THEN 'Inactive'
        WHEN COUNT(o.order_id) = 1 THEN 'New Customer'
        ELSE 'Regular Customer'
    END AS customer_type
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT
    payment_status,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount,
    CASE
        WHEN payment_status = 'Paid' THEN 'Successful'
        WHEN payment_status = 'Pending' THEN 'Waiting'
        WHEN payment_status = 'Failed' THEN 'Unsuccessful'
        ELSE 'Unknown'
    END AS payment_category
FROM payments
GROUP BY payment_status;
CREATE OR REPLACE VIEW customer_orders_view AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
SELECT *
FROM customer_orders_view;
CREATE OR REPLACE VIEW product_sales_view AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(p.price * oi.quantity) AS total_sales
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category;
SELECT *
FROM product_sales_view
ORDER BY total_quantity_sold DESC
LIMIT 5;
DELIMITER $$

CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT *
    FROM customers;
END $$

DELIMITER ;
CALL GetAllCustomers();
CREATE INDEX idx_customer_city
ON customers(city);
CREATE INDEX idx_order_date
ON orders(order_date);
EXPLAIN
SELECT *
FROM orders
WHERE order_date >= '2025-08-01';
START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 101;

COMMIT;
START TRANSACTION;

UPDATE products
SET stock_quantity = stock_quantity - 5
WHERE product_id = 102;

ROLLBACK;
SELECT *
FROM customers
WHERE email IS NULL
   OR TRIM(email) = '';

SELECT MAX(price) AS second_highest_price
FROM products
WHERE price < (
    SELECT MAX(price)
    FROM products
);
SELECT
    c.customer_id,
    c.customer_name,
    SUM(p.price * oi.quantity) AS total_sales
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC
LIMIT 3;
WITH ProductSales AS (
    SELECT
        p.category,
        p.product_name,
        SUM(oi.quantity) AS total_quantity,
        RANK() OVER (
            PARTITION BY p.category
            ORDER BY SUM(oi.quantity) DESC
        ) AS product_rank
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.status = 'Delivered'
    GROUP BY p.category, p.product_id, p.product_name
)
SELECT *
FROM ProductSales
WHERE product_rank = 1;
SELECT
    status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY status;
SELECT
    p.product_id,
    p.product_name,
    p.category
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.product_id
);


SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM orders) AS total_orders,
    (SELECT COUNT(*) FROM products) AS total_products;

SELECT
    ROUND(
        SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS delivered_percentage
FROM orders;

SELECT
    ROUND(SUM(p.price * oi.quantity), 2) AS total_delivered_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 1;
SELECT
    payment_status,
    COUNT(*) AS total_payments,
    ROUND(SUM(amount), 2) AS total_amount
FROM payments
GROUP BY payment_status;
