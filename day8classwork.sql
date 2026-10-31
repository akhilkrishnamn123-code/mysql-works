create database customer_analytics;
USE customer_analytics;
CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);
INSERT INTO customers VALUES
(1, 'Rahul', 'Nagpur'),
(2, 'Anita', 'Pune'),
(3, 'Karan', 'Mumbai'),
(4, 'Neha', 'Delhi'),
(5, 'Amit', 'Chennai');
USE customer_analytics;
CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    order_amount DECIMAL(10,2)
);
INSERT INTO orders VALUES
(101, 1, 5000),
(102, 2, 7000),
(103, 1, 3000),
(104, 3, 4500),
(105, 6, 6000);
SELECT customers.customer_name,
       orders.order_id,
       orders.order_amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
SELECT customers.customer_name,
       orders.order_id,
       orders.order_amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;
SELECT customers.customer_name,
       orders.order_id,
       orders.order_amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;