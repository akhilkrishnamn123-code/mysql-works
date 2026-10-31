create database retail_analytics;
use retail_analytics;
create table sales_data
(order_id int,city varchar(30),product varchar(50),
sales_amount decimal(10,2) );
insert into sales_data
(order_id,city,product,sales_amount)
values
(1, 'Kochi', 'Laptop', 65000.00),
(2, 'Kochi', 'Mobile', 25000.00),
(3, 'Trivandrum', 'Laptop', 70000.00),
(4, 'Calicut', 'Mobile', 30000.00),
(5, 'Kochi', 'Tablet', 18000.00),
(6, 'Trivandrum', 'Mobile', 45000.00),
(7, 'Calicut', 'Laptop', 80000.00),
(8, 'Kochi', 'Headphones', 12000.00),
(9, 'Trivandrum', 'Tablet', 22000.00),
(10, 'Calicut', 'Tablet', 15000.00),
(11, 'Kochi', 'Laptop', 55000.00),
(12, 'Trivandrum', 'Headphones', 10000.00),
(13, 'Calicut', 'Mobile', 35000.00),
(14, 'Kochi', 'Mobile', 40000.00),
(15, 'Trivandrum', 'Laptop', 60000.00);
select * from sales_data;
select
city,sum(sales_amount)as total_sales
from sales_data
group by city;
select * from sales_data;
SELECT
    product,
    SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY product;
select city,sum(sales_amount)as total_sales
from sales_data
group by city
having SUM(sales_amount)>50000;
SELECT
    product,
    SUM(sales_amount) AS total_sales
FROM sales_data
GROUP BY product
ORDER BY total_sales DESC
LIMIT 3;