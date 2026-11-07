create database retail_analytics;
use retail_analytics;
create table customers
( customer_id int,customer_name varchar(50),city varchar(30),total_purchase int, email varchar(50) );
INSERT INTO customers
(customer_id, customer_name, city, total_purchase, email)
VALUES
(101, 'Rahul', 'delhi', 62000, 'rahul@mail.com'),
(102, 'Anita', 'Mumbai', 18000, 'anita@mail.com'),
(103, 'Karan', 'delhi', 32000, 'karan@mail.com'),
(104, 'Neha', 'Chennai', NULL, 'neha@mail.com'),
(105, 'Amit', 'mumbai', 54000, 'amit@mail.com'),
(106, 'Pooja', 'Delhi', 15000, 'pooja@mail.com');
select * from customers;
SELECT  customer_id,customer_name,total_purchase,
case  when	total_purchase >=50000 then 'premium'
when total_purchase >=20000 then 'standard'
else 'basic'
end as customer_segment from customers;
UPDATE customers
SET total_purchase = IFNULL(total_purchase, 0);
select * from customers;
update customers
set city=upper(trim(city));
select distinct email from customers;	
select * from customers where total_purchase >=0;
select * from customers;