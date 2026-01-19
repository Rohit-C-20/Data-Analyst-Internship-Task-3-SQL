create DATABASE task3_superstore;
USE task3_superstore;

create table superstore(
row_id int,
order_id varchar(20),
order_date varchar(20),
ship_date varchar(20),
ship_mode varchar(30),
customer_id varchar(20),
customer_name varchar(100),
segment varchar(30),
country varchar(50),
city varchar(50),
state varchar(50),
postal_code varchar(20),
region varchar(20),
product_id varchar(30),
category varchar(30),
sub_category varchar(30),
product_name varchar(200),
sales decimal(10,4),
quantity int,
discount decimal(5,2),
profit decimal(10,4)
);

select * from superstore;

select count(*) from superstore;

select * from superstore limit 10;

select * from superstore
where category = 'Technology';

select order_id,customer_name,category,sales,profit
from superstore
order by sales desc
limit 10;

select category,
sum(sales) as total_sales,
sum(profit) as total_profit
from superstore
group by category
order by total_sales desc;

select region,segment,sum(sales) as total_sales
from superstore
group by region,segment
order by total_sales desc;

select category,sum(Sales) as total_sales
from superstore
group by category
having sum(Sales) > 100000
order by total_sales desc;

select distinct customer_name
from superstore
where customer_name like 'A%';

select customer_name,
sum(sales) as total_spend
from superstore
group by customer_name
order by total_spend desc
limit 5;