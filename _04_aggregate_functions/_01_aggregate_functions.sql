-- 1. count()

-- count the total no of rows
select count(*) 
from _04_aggregate_functions.sales;

-- count the no of entites(non null) in discount column
select count(discount)
from _04_aggregate_functions.sales;

-- print the unique cities
select count(distinct city)
from _04_aggregate_functions.sales;

-- print the count of  unique products
select count(distinct product)
from _04_aggregate_functions.sales;

-- print the unique products names
select distinct product
from _04_aggregate_functions.sales;

-- particular orders places by the customer
select count(*)
from _04_aggregate_functions.sales
where customer_name ilike 'RaHuL';

-- i need all furniture orders
select count(*)
from _04_aggregate_functions.sales
where category ilike 'furniture';


-- 2. sum() : applied on numeirc columns

-- calculate the total sales amount
select sum(sales_amount)
from _04_aggregate_functions.sales;

-- how many quantites sold
select sum(quantity) as "Total Quantites sold"
from _04_aggregate_functions.sales;

-- total sales from hyd
select sum(sales_amount)
from _04_aggregate_functions.sales
where city ilike 'hyderabad';


-- 3. avg() : applied on numeric columns  (average order value)

-- overall average sales
select avg(sales_amount)
from _04_aggregate_functions.sales;

select round(avg(sales_amount),3)
from _04_aggregate_functions.sales;

-- average salses by a particular category
select avg(sales_amount)
from _04_aggregate_functions.sales
where category ilike 'electronics';


-- 4. min
select min(sales_amount)
from _04_aggregate_functions.sales;

-- 5. max
select max(sales_amount)
from _04_aggregate_functions.sales;


-- Q1 :  display total orders, quantity and revenue

-- Q2 : display the min, max and average

-- Q3 : find the highest electronics sales (hint : max)

-- Q4 : find the average quantity sold in mumbai

-- Q5 :  no of unique customers














