CREATE DATABASE ecommerce_sales;
USE ecommerce_sales;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    city VARCHAR(50),
    signup_date DATE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);
INSERT INTO customers
(customer_name,gender,city,signup_date)
VALUES
('Swathi','Female','Hyderabad','2024-01-10'),
('Rahul','Male','Bangalore','2024-02-12'),
('Priya','Female','Chennai','2024-03-15'),
('Kiran','Male','Hyderabad','2024-04-01'),
('Anjali','Female','Mumbai','2024-05-20');
INSERT INTO products
(product_name,category,price)
VALUES
('Laptop','Electronics',55000),
('Mobile','Electronics',25000),
('Shoes','Fashion',2000),
('Watch','Accessories',3500),
('Headphones','Electronics',1500);
INSERT INTO orders
(customer_id,order_date,order_status)
VALUES
(1,'2024-06-01','Delivered'),
(2,'2024-06-02','Delivered'),
(3,'2024-06-03','Pending'),
(1,'2024-06-10','Delivered'),
(5,'2024-06-12','Cancelled');
INSERT INTO order_items
(order_id,product_id,quantity,unit_price)
VALUES
(1,1,1,55000),
(1,5,2,1500),
(2,2,1,25000),
(3,3,2,2000),
(4,4,1,3500),
(4,3,2,2000),
(5,2,1,25000);
SELECT SUM(quantity*unit_price) AS Total_Revenue
FROM order_items;
SELECT COUNT(*) AS Total_Orders
FROM orders;
SELECT COUNT(*) AS Total_Customers
FROM customers;
SELECT
SUM(quantity*unit_price)/COUNT(DISTINCT order_id)
AS Average_Order_Value
FROM order_items;
SELECT
p.category,
SUM(oi.quantity*oi.unit_price) AS Revenue
FROM products p
JOIN order_items oi
ON p.product_id=oi.product_id
GROUP BY p.category;
SELECT
MONTH(order_date) AS Month,
SUM(quantity*unit_price) AS Revenue
FROM orders o
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY MONTH(order_date);
SELECT
c.customer_name,
SUM(oi.quantity*oi.unit_price) AS Total_Spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.customer_name
ORDER BY Total_Spent DESC
LIMIT 10;
SELECT
customer_id,
COUNT(order_id) AS Orders_Count
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id)>1;
SELECT
c.customer_name,
SUM(oi.quantity*oi.unit_price) AS CLV
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.customer_name
ORDER BY CLV DESC;
SELECT
c.city,
SUM(oi.quantity*oi.unit_price) AS Revenue
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN order_items oi
ON o.order_id=oi.order_id
GROUP BY c.city
ORDER BY Revenue DESC;
SELECT
p.product_name,
SUM(oi.quantity) AS Quantity_Sold
FROM products p
JOIN order_items oi
ON p.product_id=oi.product_id
GROUP BY p.product_name
ORDER BY Quantity_Sold DESC;
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS customer_lifetime_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY customer_lifetime_value DESC;
SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;