create database company_analytics;
use company_analytics;
create table employees
( emp_id int, emp_name varchar(50),
department varchar(50),
salary int);
INSERT INTO employees VALUES
(1, 'Rahul', 'IT', 60000),
(2, 'Anita', 'IT', 52000),
(3, 'Karan', 'HR', 45000),
(4, 'Neha', 'HR', 48000),
(5, 'Amit', 'Finance', 70000),
(6, 'Pooja', 'Finance', 65000);
SELECT * FROM employees;
SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);
use company_analytics;
create table  orders
( order_id int,customer_id int,amount int);
create table customers
(customer_id int,customer_name varchar(50));
INSERT INTO customers VALUES
(1, 'Rahul'),
(2, 'Anita'),
(3, 'Karan'),
(4, 'Neha'),
(5, 'Amit');
INSERT INTO orders VALUES
(101, 1, 5000),
(102, 2, 7000),
(103, 1, 3000),
(104, 3, 4500);
SELECT *
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
SELECT *
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
SELECT *
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department = 'HR'
);
SELECT *
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department = 'HR'
);