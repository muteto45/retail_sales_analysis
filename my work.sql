CREATE DATABASE retail_sales;
show databases

use retail_sales;

SELECT * 
FROM retail_sales_dataset

create table sales_dataset
like retail_sales_dataset;

select *
from sales_dataset;

insert sales_dataset
select *
from retail_sales_dataset;

select *,
row_number() over(
partition by customer_id,`order_date`,customer_age,delivery_days,total_amount) as row_num
from retail_sales_dataset;

with duplicate_cte as
(
select *,
row_number() over(
partition by customer_id,`order_date`,customer_age,delivery_days,total_amount) as row_num
from retail_sales_dataset
)
select *
from duplicate_cte
where row_num > 1;

select distinct(profit)
from retail_sales_dataset;

select `order_date`
from retail_sales_dataset;

select `order_date`,
STR_TO_DATE(order_date, '%Y-%m-%d')
from retail_sales_dataset;

DESCRIBE retail_sales_dataset;

UPDATE retail_sales_dataset
SET order_date = STR_TO_DATE(order_date, '%Y-%m-%d');

ALTER TABLE retail_sales_dataset
MODIFY COLUMN order_date DATE;

select *
from retail_sales_dataset
where null;

-##Total sales and profit.

select sum(profit) as total_profit,
sum(total_amount) as overall_total_amount
from retail_sales_dataset;

select product_name ,sum(quantity), sum(total_amount)
from retail_sales_dataset
group by product_name
order by sum(total_amount) desc
limit 5 ;

-##Find the top 5 products with the highest total profit.

select product_name ,sum(quantity), sum(profit)
from retail_sales_dataset
group by product_name
order by sum(profit) desc
limit 5 ;

-##Monthly revenue trends.

select min(`order_date`),max(`order_date`)
from retail_sales_dataset;

select month(`order_date`),
 COUNT(*) AS total_orders,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue
from retail_sales_dataset
group by month(`order_date`);

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    SUM(total_amount) AS total_revenue
FROM retail_sales_dataset
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
   sales_year,
   sales_month;
   
select distinct(gender),
count(gender)
from retail_sales_dataset
group by (gender) ;
-##Customer purchasing behaviour.
select customer_id,
count(customer_id) quantity
from retail_sales_dataset
group by customer_id
order by quantity desc;

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM retail_sales_dataset
GROUP BY customer_id
ORDER BY total_orders DESC;

SELECT
    customer_id,
    count(customer_id),
    SUM(total_amount) AS total_spent
FROM retail_sales_dataset
GROUP BY customer_id
ORDER BY total_spent DESC;

-##Regional sales performance.

select region,
sum(quantity) total_quantity
from retail_sales_dataset
group by region
order by total_quantity asc;

select discount_pct,
count(discount_pct) as total_discount ,
returned
from retail_sales_dataset
group by returned,
	discount_pct
order by total_discount asc;
    
ALTER TABLE retail_sales_dataset
MODIFY COLUMN discount_pct int;

SELECT
    discount_pct,
    SUM(discount_pct) AS total_discount
FROM retail_sales_dataset
WHERE returned = 'Yes'
GROUP BY discount_pct
ORDER BY discount_pct;

select
	discount_pct , 
	count(*) as total_return
from retail_sales_dataset
where returned = 'yes'
group by discount_pct
order by total_return asc
limit 3;

SELECT
    discount_pct,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) AS returned_transactions,
    ROUND(
        SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM retail_sales_dataset
GROUP BY discount_pct
ORDER BY discount_pct ASC;
