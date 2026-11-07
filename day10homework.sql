CREATE DATABASE sales_reporting;
use sales_reporting;
CREATE TABLE sales_orders (
    order_id INT,
    customer_name VARCHAR(50),
    email VARCHAR(50),
    order_date DATE,
    delivery_date DATE,
    sales_amount DECIMAL(10,2)
);
INSERT INTO sales_orders
(order_id, customer_name, email, order_date, delivery_date, sales_amount)
VALUES
(101, 'RAVI kumar', 'RAVI@MAIL.COM', '2024-01-10', '2024-01-15', 8500),
(102, 'Sneha Rao', 'sneha@mail.com', '2024-01-22', '2024-01-28', 9200),
(103, 'Amit Shah', 'AMIT@mail.com', '2024-02-05', '2024-02-12', 7800),
(104, 'pooja mehta', 'pooja@mail.com', '2024-02-18', '2024-02-25', 8600),
(105, 'Karan Patel', 'KARAN@mail.com', '2024-03-08', '2024-03-16', 9900),
(106, 'Neha Singh', 'neha@mail.com', '2024-03-20', '2024-03-29', 8700);
select * from sales_orders;
update sales_orders
set customer_name =trim(customer_name);
update sales_orders
set email=lower(email);
select * from sales_orders;
select order_id,
customer_name,
datediff(delivery_date,order_date) as delivery_days
from sales_orders;
select order_id,customer_name,order_date,
adddate(order_date, interval 7 day) as followup_date
from sales_orders;
SELECT
    MONTH(order_date) AS sales_month,
    MONTHNAME(order_date) AS month_name,
    SUM(sales_amount) AS total_sales
FROM sales_orders
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY sales_month;
SELECT
    order_id,
    customer_name,
    DATE_FORMAT(order_date, '%d-%b-%Y') AS formatted_order_date,
    DATE_FORMAT(delivery_date, '%d-%b-%Y') AS formatted_delivery_date,
    sales_amount
FROM sales_orders;