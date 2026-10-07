CREATE SCHEMA IF NOT EXISTS _03_single_row_functions;


DROP TABLE IF EXISTS _03_single_row_functions.employees;



CREATE TABLE _03_single_row_functions.employees
(
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2),
    experience_years NUMERIC(4,1),
    hire_date DATE,
    remarks VARCHAR(100)
);


INSERT INTO _03_single_row_functions.employees VALUES

(1,'john','smith',
'hyderabad',
'john.smith@gmail.com',
'9876543210',
60500.75,
5000.50,
2.5,
'2022-01-15',
' excellent employee'),

(2,'EMMA','JOHNSON','BENGALURU',
'EMMA@YAHOO.COM',
'9876543211',
55000.25,
NULL,
4.2,
'2021-03-10',
'Team Lead '),

(3,'MiChAeL','Brown','Chennai',
'michael@gmail.com',
'9876543212',
70000.99,
8500.00,
6.8,
'2020-07-22',
'Top Performer'),

(4,'Sophia','Williams','Hyderabad',
NULL,
'9876543213',
65000.10,
6000.00,
1.9,
'2023-02-01',
'  New Joiner'),

(5,'James','DAVIS','Mumbai',
'james@gmail.com',
NULL,
50000.00,
NULL,
3.4,
'2022-09-12',
'Good Employee'),

(6,' Jennifer ',' Wilson ','Delhi',
'jennifer@company.com',
'9123456789',
58250.80,
3000.75,
5.6,
'2021-11-20',
'Needs Improvement');