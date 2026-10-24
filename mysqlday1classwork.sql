CREATE DATABASE retail_analytics;
SHOW DATABASES;
USE retail_analytics;
CREATE TABLE  CUSTOMERS(
CUSTOMER_ID INT PRIMARY KEY,
FULL_NAME VARCHAR(50),
GENDER ENUM('M','F'),CITY VARCHAR(30),
IS_ACTIVE boolean);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
);
ALTER TABLE products
ADD stock_count INT;
create table orders(
order_id int primary key,
customer_id int,
order_date date,
total_amount decimal(10,2)
);
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);
SHOW TABLES;
DESCRIBE customers;
describe products;
describe orders;
SHOW CREATE TABLE orders;
USE retail_analytics;

INSERT INTO customers
(customer_id, full_name, gender, city, is_active)
VALUES
(1, 'Akhil', 'M', 'Kochi', TRUE),
(2, 'Anu', 'F', 'Thrissur', TRUE),
(3, 'Rahul', 'M', 'Calicut', FALSE);
SELECT * FROM customers;
INSERT INTO customers
(customer_id, full_name, gender, city, is_active)
VALUES
(4, 'Nikhil', 'M', 'Kochi', TRUE);
SELECT * FROM customers;
INSERT INTO products
(product_id, product_name, category, price, manufacture_year, stock_count)
VALUES
(101, 'Laptop', 'Electronics', 55000.00, 2025, 10),
(102, 'Mobile Phone', 'Electronics', 18000.00, 2024, 25),
(103, 'Office Chair', 'Furniture', 4500.00, 2025, 15),
(104, 'Notebook', 'Stationery', 80.00, 2026, 100),
(105, 'Headphones', 'Electronics', 1500.00, 2024, 30);
select* from products;
INSERT INTO orders
(order_id, customer_id, order_date, total_amount)
VALUES
(1001, 1, '2026-10-20', 55000.00),
(1002, 2, '2026-10-21', 18000.00),
(1003, 3, '2026-10-22', 4500.00),
(1004, 1, '2026-10-23', 1580.00),
(1005, 2, '2026-10-24', 80.00);
select * from orders;

select * from customers;
select * from products;
select * from orders;
