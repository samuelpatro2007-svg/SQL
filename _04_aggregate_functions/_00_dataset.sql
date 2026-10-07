CREATE SCHEMA IF NOT EXISTS _04_aggregate_functions;


DROP TABLE IF EXISTS _04_aggregate_functions.sales;


CREATE TABLE _04_aggregate_functions.sales
(
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    category VARCHAR(30),
    city VARCHAR(30),
    quantity INT,
    unit_price NUMERIC(10,2),
    discount NUMERIC(10,2),
    sales_amount NUMERIC(10,2),
    order_date DATE
);



INSERT INTO _04_aggregate_functions.sales
VALUES

(1,'Rahul','Laptop','Electronics','Hyderabad',2,55000,5000,105000,'2024-01-05'),

(2,'Rahul','Mouse','Electronics','Hyderabad',5,500,0,2500,'2024-01-08'),

(3,'Priya','Chair','Furniture','Bengaluru',3,4000,500,11500,'2024-01-10'),

(4,'Amit','Laptop','Electronics','Mumbai',1,60000,0,60000,'2024-01-15'),

(5,'Sneha','Desk','Furniture','Hyderabad',2,8000,1000,15000,'2024-01-20'),

(6,'Rahul','Keyboard','Electronics','Hyderabad',4,1200,200,4600,'2024-01-22'),

(7,'Priya','Table','Furniture','Chennai',1,15000,1500,13500,'2024-01-25'),

(8,'Vikram','Monitor','Electronics','Delhi',2,18000,1000,35000,'2024-02-01'),

(9,'Sneha','Laptop','Electronics','Hyderabad',1,65000,5000,60000,'2024-02-05'),

(10,'Arjun','Chair','Furniture','Mumbai',6,3500,500,20500,'2024-02-08'),

(11,'Rahul','Monitor','Electronics','Hyderabad',2,18000,0,36000,'2024-02-12'),

(12,'Priya','Keyboard','Electronics','Bengaluru',5,1000,100,4900,'2024-02-15'),

(13,'Amit','Desk','Furniture','Mumbai',2,8500,500,16500,'2024-02-18'),

(14,'Sneha','Mouse','Electronics','Delhi',10,600,0,6000,'2024-02-20'),

(15,'Arjun','Laptop','Electronics','Mumbai',2,58000,3000,113000,'2024-02-25'),

(16,'Vikram','Table','Furniture','Delhi',1,14000,500,13500,'2024-03-02'),

(17,'Rahul','Laptop','Electronics','Hyderabad',1,62000,2000,60000,'2024-03-05'),

(18,'Priya','Monitor','Electronics','Chennai',2,17500,500,34500,'2024-03-08'),

(19,'Amit','Chair','Furniture','Mumbai',4,3800,300,14900,'2024-03-12'),

(20,'Sneha','Keyboard','Electronics','Hyderabad',3,1200,100,3500,'2024-03-15');