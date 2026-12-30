USE ecommerce_analysis;

SHOW TABLES;

SELECT 'Customers' AS table_name, COUNT(*) AS total FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments;
SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

SHOW PROCEDURE STATUS
WHERE Db = 'ecommerce_analysis';

SHOW INDEX FROM customers;
SHOW INDEX FROM orders;
