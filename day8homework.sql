create database sales_comparison;
use sales_comparison;
create table online_orders
(order_id int,customer_name varchar(50),
amount decimal(10,2));
CREATE TABLE store_orders
(order_id int,customer_name varchar(50),
amount decimal(10,2));
INSERT INTO online_orders VALUES
(201, 'Rahul', 8000),
(202, 'Anita', 6500),
(203, 'Karan', 7200),
(204, 'Neha', 5400);
INSERT INTO store_orders VALUES
(301, 'Rahul', 4000),
(302, 'Amit', 6000),
(303, 'Karan', 5000),
(304, 'Pooja', 4500);
SELECT customer_name from online_orders
union 
select customer_name from store_orders;
SELECT customer_name FROM online_orders
UNION ALL
SELECT customer_name FROM store_orders;
USE customer_analytics;
SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id

UNION

SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.order_amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;