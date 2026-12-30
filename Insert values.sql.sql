USE ecommerce_analysis;
SELECT DATABASE();
SHOW TABLES;

USE ecommerce_analysis;

INSERT INTO customers
(customer_id, customer_name, email, city, signup_date)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Hyderabad', '2025-01-10'),
(2, 'Priya Reddy', 'priya@gmail.com', 'Bangalore', '2025-01-15'),
(3, 'Arjun Kumar', 'arjun@gmail.com', 'Chennai', '2025-02-01'),
(4, 'Sneha Patel', 'sneha@gmail.com', 'Mumbai', '2025-02-10'),
(5, 'Vijay Krishna', 'vijay@gmail.com', 'Rajahmundry', '2025-02-15'),
(6, 'Ananya Rao', 'ananya@gmail.com', 'Hyderabad', '2025-03-01'),
(7, 'Kiran Reddy', 'kiran@gmail.com', 'Pune', '2025-03-10'),
(8, 'Divya Singh', 'divya@gmail.com', 'Delhi', '2025-03-15'),
(9, 'Manoj Kumar', 'manoj@gmail.com', 'Chennai', '2025-04-01'),
(10, 'Pooja Sharma', 'pooja@gmail.com', 'Mumbai', '2025-04-10'),
(11, 'Suresh Babu', 'suresh@gmail.com', 'Hyderabad', '2025-04-15'),
(12, 'Keerthi Reddy', 'keerthi@gmail.com', 'Bangalore', '2025-05-01'),
(13, 'Ravi Teja', 'ravi@gmail.com', 'Vijayawada', '2025-05-10'),
(14, 'Neha Gupta', 'neha@gmail.com', 'Delhi', '2025-05-15'),
(15, 'Ajay Kumar', 'ajay@gmail.com', 'Pune', '2025-06-01'),
(16, 'Lakshmi Devi', 'lakshmi@gmail.com', 'Rajahmundry', '2025-06-10'),
(17, 'Varun Reddy', 'varun@gmail.com', 'Hyderabad', '2025-06-15'),
(18, 'Meena Kumari', 'meena@gmail.com', 'Chennai', '2025-07-01'),
(19, 'Sai Charan', 'sai@gmail.com', 'Bangalore', '2025-07-10'),
(20, 'Nikhil Verma', 'nikhil@gmail.com', 'Mumbai', '2025-07-15');

SELECT * FROM customers;
SELECT COUNT(*) AS Total_Customers
FROM customers;

INSERT INTO products
(product_id, product_name, category, price, stock_quantity)
VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Smartphone', 'Electronics', 25000, 35),
(103, 'Headphones', 'Electronics', 2000, 50),
(104, 'Smart Watch', 'Electronics', 5000, 30),
(105, 'Keyboard', 'Accessories', 1200, 40),
(106, 'Mouse', 'Accessories', 700, 60),
(107, 'Office Chair', 'Furniture', 8500, 15),
(108, 'Study Table', 'Furniture', 6500, 12),
(109, 'Backpack', 'Fashion', 1800, 45),
(110, 'Shoes', 'Fashion', 3000, 25),
(111, 'T-Shirt', 'Fashion', 800, 70),
(112, 'Washing Machine', 'Home Appliances', 22000, 10),
(113, 'Refrigerator', 'Home Appliances', 30000, 8),
(114, 'Bluetooth Speaker', 'Electronics', 3500, 25),
(115, 'Monitor', 'Electronics', 12000, 18);

SELECT * FROM products;
SELECT COUNT(*) AS Total_Products
FROM products;

INSERT INTO orders
(order_id, customer_id, order_date, status)
VALUES
(1001,1,'2025-08-01','Delivered'),
(1002,2,'2025-08-02','Delivered'),
(1003,3,'2025-08-03','Shipped'),
(1004,4,'2025-08-04','Delivered'),
(1005,5,'2025-08-05','Cancelled'),
(1006,6,'2025-08-06','Delivered'),
(1007,7,'2025-08-07','Pending'),
(1008,8,'2025-08-08','Delivered'),
(1009,9,'2025-08-09','Shipped'),
(1010,10,'2025-08-10','Delivered'),
(1011,11,'2025-08-11','Delivered'),
(1012,12,'2025-08-12','Cancelled'),
(1013,13,'2025-08-13','Delivered'),
(1014,14,'2025-08-14','Pending'),
(1015,15,'2025-08-15','Delivered'),
(1016,16,'2025-08-16','Shipped'),
(1017,17,'2025-08-17','Delivered'),
(1018,18,'2025-08-18','Delivered'),
(1019,19,'2025-08-19','Cancelled'),
(1020,20,'2025-08-20','Delivered'),
(1021,1,'2025-09-01','Delivered'),
(1022,2,'2025-09-02','Delivered'),
(1023,3,'2025-09-03','Pending'),
(1024,4,'2025-09-04','Delivered'),
(1025,5,'2025-09-05','Shipped'),
(1026,6,'2025-09-06','Delivered'),
(1027,7,'2025-09-07','Delivered'),
(1028,8,'2025-09-08','Cancelled'),
(1029,9,'2025-09-09','Delivered'),
(1030,10,'2025-09-10','Delivered');

INSERT INTO order_items
(item_id, order_id, product_id, quantity)
VALUES
(1,1001,101,1),
(2,1002,102,1),
(3,1003,103,2),
(4,1004,104,1),
(5,1005,105,2),
(6,1006,106,3),
(7,1007,107,1),
(8,1008,108,1),
(9,1009,109,2),
(10,1010,110,1),
(11,1011,111,3),
(12,1012,112,1),
(13,1013,113,1),
(14,1014,114,2),
(15,1015,115,1),
(16,1016,101,1),
(17,1017,102,2),
(18,1018,103,3),
(19,1019,104,1),
(20,1020,105,2),
(21,1021,106,2),
(22,1022,107,1),
(23,1023,108,1),
(24,1024,109,3),
(25,1025,110,2),
(26,1026,111,4),
(27,1027,112,1),
(28,1028,113,1),
(29,1029,114,2),
(30,1030,115,2);

INSERT INTO payments
(payment_id, order_id, amount, payment_status)
VALUES
(1,1001,55000,'Paid'),
(2,1002,25000,'Paid'),
(3,1003,4000,'Paid'),
(4,1004,5000,'Paid'),
(5,1005,2400,'Failed'),
(6,1006,2100,'Paid'),
(7,1007,8500,'Pending'),
(8,1008,6500,'Paid'),
(9,1009,3600,'Paid'),
(10,1010,3000,'Paid'),
(11,1011,2400,'Paid'),
(12,1012,22000,'Failed'),
(13,1013,30000,'Paid'),
(14,1014,7000,'Pending'),
(15,1015,12000,'Paid'),
(16,1016,55000,'Paid'),
(17,1017,50000,'Paid'),
(18,1018,6000,'Paid'),
(19,1019,5000,'Failed'),
(20,1020,2400,'Paid'),
(21,1021,1400,'Paid'),
(22,1022,8500,'Paid'),
(23,1023,6500,'Pending'),
(24,1024,5400,'Paid'),
(25,1025,6000,'Paid'),
(26,1026,3200,'Paid'),
(27,1027,22000,'Paid'),
(28,1028,30000,'Failed'),
(29,1029,7000,'Paid'),
(30,1030,24000,'Paid');

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total
FROM customers
UNION ALL
SELECT 'Products', COUNT(*) FROM products
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Payments', COUNT(*) FROM payments;

