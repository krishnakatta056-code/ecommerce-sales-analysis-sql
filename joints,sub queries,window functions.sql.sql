USE ecommerce_analysis;

SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    p.product_name,
    oi.order_id,
    oi.quantity,
    p.price
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id;

SELECT
    c.customer_name,
    COUNT(o.order_id) AS Total_Orders
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Orders DESC;

SELECT
    p.product_name,
    SUM(oi.quantity) AS Total_Quantity_Sold
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Quantity_Sold DESC;

SELECT
    c.customer_name,
    o.order_id,
    o.status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

SELECT
    p.product_name,
    COALESCE(SUM(oi.quantity), 0) AS Total_Sold
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    p.product_name,
    oi.order_id,
    oi.quantity
FROM products p
RIGHT JOIN order_items oi
ON p.product_id = oi.product_id;

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    oi.quantity
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;

SELECT
    c.customer_name,
    SUM(p.price * oi.quantity) AS Total_Purchase
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY Total_Purchase DESC;

SELECT
    p.category,
    SUM(p.price * oi.quantity) AS Total_Sales
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY Total_Sales DESC;

SELECT
    c.customer_name,
    o.order_id,
    o.status AS Order_Status,
    py.amount,
    py.payment_status
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN payments py
    ON o.order_id = py.order_id
WHERE py.payment_status = 'Paid';

SELECT
    SUM(amount) AS Total_Paid_Amount
FROM payments
WHERE payment_status = 'Paid';

SELECT
    c.customer_name,
    p.product_name
FROM customers c
CROSS JOIN products p;

SELECT
    c1.customer_name AS Customer_1,
    c2.customer_name AS Customer_2,
    c1.city
FROM customers c1
INNER JOIN customers c2
ON c1.city = c2.city
AND c1.customer_id < c2.customer_id;

SELECT
    c.customer_name,
    SUM(p.price * oi.quantity) AS Purchase_Value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY Purchase_Value DESC
LIMIT 5;
USE ecommerce_analysis;

SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT product_name, price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);

SELECT customer_id, customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

SELECT customer_id, customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

SELECT p.product_name, p.category, p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
);

SELECT c.customer_id, c.customer_name
FROM customers c
WHERE (
    SELECT COUNT(*)
    FROM orders o
    WHERE o.customer_id = c.customer_id
) > 1;

SELECT p.product_name, p.category, p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
);

SELECT o.order_id, o.customer_id, o.status
FROM orders o
WHERE EXISTS (
    SELECT 1
    FROM payments py
    WHERE py.order_id = o.order_id
      AND py.amount > 10000
);

WITH CategoryAverage AS (
    SELECT
        category,
        AVG(price) AS avg_price
    FROM products
    GROUP BY category
)
SELECT *
FROM CategoryAverage
ORDER BY avg_price DESC;

WITH CustomerSales AS (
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
)
SELECT *
FROM CustomerSales
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    order_id,
    customer_id,
    order_date,
    ROW_NUMBER() OVER (
        ORDER BY order_date
    ) AS Row_Num
FROM orders;

SELECT
    product_name,
    price,
    RANK() OVER (
        ORDER BY price DESC
    ) AS Product_Rank
FROM products;

WITH CustomerOrders AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS total_orders
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    total_orders,
    DENSE_RANK() OVER (
        ORDER BY total_orders DESC
    ) AS Customer_Rank
FROM CustomerOrders;

SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS Category_Rank
FROM products;

WITH MonthlySales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS Sales_Month,
        SUM(p.price * oi.quantity) AS Revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    Sales_Month,
    Revenue,
    LAG(Revenue) OVER (
        ORDER BY Sales_Month
    ) AS Previous_Month_Revenue
FROM MonthlySales;

WITH MonthlySales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS Sales_Month,
        SUM(p.price * oi.quantity) AS Revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    Sales_Month,
    Revenue,
    LEAD(Revenue) OVER (
        ORDER BY Sales_Month
    ) AS Next_Month_Revenue
FROM MonthlySales;

WITH MonthlySales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS Sales_Month,
        SUM(p.price * oi.quantity) AS Revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    JOIN products p
        ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
SalesComparison AS (
    SELECT
        Sales_Month,
        Revenue,
        LAG(Revenue) OVER (
            ORDER BY Sales_Month
        ) AS Previous_Revenue
    FROM MonthlySales
)
SELECT
    Sales_Month,
    Revenue,
    Previous_Revenue,
    Revenue - Previous_Revenue AS Sales_Difference
FROM SalesComparison;

WITH CustomerOrders AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS Total_Orders
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    Total_Orders,
    NTILE(4) OVER (
        ORDER BY Total_Orders DESC
    ) AS Customer_Group
FROM CustomerOrders;


SELECT
    product_name,
    category,
    price,
    FIRST_VALUE(product_name) OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS Highest_Priced_Product
FROM products;

