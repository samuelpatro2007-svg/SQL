-- 1. current date
select current_date;  -- gives you the today date

select current_date as today;  -- you are just changing the name of the column. thats it..

select employee_id,
	   first_name, 
	   hire_date,
	   current_date - hire_date as "No of Days Worked"
from _03_single_row_functions.employees
order by "No of Days Worked" desc;


-- alternate
select employee_id,
	   first_name, 
	   hire_date,
	   current_date - hire_date as "No of Days Worked"
from _03_single_row_functions.employees
order by current_date - hire_date desc;


-- 2. current_time
select current_time;

select current_time as "Current time";

-- current_time - entry time


 
-- 3. current_timestamp & now : date + time

select current_timestamp;

select now();


-- 4. local time ( they dont follow the timezone)
select localtime;

select localtimestamp;

-- 5. age
select age('2020-07-11'); -- give you the age till date (error ?)

select age('2026-05-07','2020-07-11');

select '2026-08-15'::date - '2025-08-15'::date;  -- calculates the no of days between two dates (alternate)


-- tell me the experience of each person till date
select 
	employee_id,
	first_name,
	hire_date,
	salary,
	age(current_date,hire_date) as experience
from _03_single_row_functions.employees;


-- highest to lowest experience
select 
	employee_id,
	first_name,
	hire_date,
	salary,
	age(current_date,hire_date) as experience
from _03_single_row_functions.employees
order by experience desc;


-- Extraction
select extract(year from current_date);
select extract(month from current_date);
select extract(day from current_date);
select extract(hour from current_timestamp);
select extract(minute from current_time);
select extract(second from current_time);


-- Task : extract year of joining for every employee

select date_part('year', current_date);  -- works similar to extract  ( no diff between date_part and extract)


select date_trunc('year', current_timestamp);  -- removes the month, day keeping them to defaults

select date_trunc('day', current_timestamp);




-- Arthematics

select current_date;

select current_date + 1;  -- tommorow
select current_date - 1;  -- tommorow

select current_date + 7;  -- after 1 week

select current_date + interval '1 day';  -- alternate

select current_date + interval '4 years';

select current_timestamp + interval '1 hour';

select current_timestamp + interval '30 minutes';

select current_timestamp + interval '90 seconds';


-- represent the probation periods of all employees
select 
	employee_id,
	first_name,
	hire_date,
	hire_date + interval '90 days' as "Probotion End"
from _03_single_row_functions.employees;



select employee_id, first_name, current_date+7 as "Dead Line" 
from _03_single_row_functions.employees;


-- Displays employees who joined after 1st January 2022.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE hire_date > '2022-01-01';

-- Displays employees who joined before 1st January 2022.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE hire_date < '2022-01-01';

-- Displays employees who joined during the year 2022.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE hire_date BETWEEN '2022-01-01'
                    AND '2022-12-31';

-- Displays employees who joined in the month of January.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE EXTRACT(MONTH FROM hire_date)=1;


-- Displays employees with more than two years of experience.
SELECT
    employee_id,
    first_name,
    hire_date,
    AGE(hire_date)
FROM _03_single_row_functions.employees
WHERE AGE(hire_date) > INTERVAL '2 years';

-- Displays employees who joined during the current year.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE EXTRACT(YEAR FROM hire_date)=EXTRACT(YEAR FROM CURRENT_DATE);

-- Displays employees who joined in the current month.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE EXTRACT(MONTH FROM hire_date)=EXTRACT(MONTH FROM CURRENT_DATE);

-- Displays employees ordered from newest to oldest.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
ORDER BY hire_date DESC;

-- Displays employees ordered from oldest to newest.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
ORDER BY hire_date ASC;



-- Display today's date.
SELECT CURRENT_DATE;

-- Display the current time.
SELECT CURRENT_TIME;

-- Display the current timestamp.
SELECT CURRENT_TIMESTAMP;

-- Display the current timestamp using NOW().
SELECT NOW();

-- Display the local time.
SELECT LOCALTIME;

-- Display the local timestamp.
SELECT LOCALTIMESTAMP;

-- Calculate the age from a given date.
SELECT AGE('2022-01-15');

-- Extract the current year.
SELECT EXTRACT(YEAR FROM CURRENT_DATE);

-- Extract the current month.
SELECT EXTRACT(MONTH FROM CURRENT_DATE);

-- Extract the current day.
SELECT EXTRACT(DAY FROM CURRENT_DATE);

-- Return the current year using DATE_PART().
SELECT DATE_PART('year', CURRENT_DATE);

-- Return the current month using DATE_PART().
SELECT DATE_PART('month', CURRENT_DATE);

-- Truncate the current timestamp to the month.
SELECT DATE_TRUNC('month', CURRENT_TIMESTAMP);

-- Add one month to today's date.
SELECT CURRENT_DATE + INTERVAL '1 month';

-- Add one year to today's date.
SELECT CURRENT_DATE + INTERVAL '1 year';

-- Subtract one week from today's date.
SELECT CURRENT_DATE - INTERVAL '7 days';


-- Display employees who joined after 2022.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE hire_date > '2022-01-01';

-- Display employees who joined in the first quarter.
SELECT
    employee_id,
    first_name,
    hire_date
FROM _03_single_row_functions.employees
WHERE EXTRACT(QUARTER FROM hire_date)=1;


-- CURRENT_DATE      -> Returns today's date.
-- CURRENT_TIME      -> Returns the current time.
-- CURRENT_TIMESTAMP -> Returns the current date and time.
-- NOW()             -> Returns the current timestamp.
-- LOCALTIME         -> Returns the local time.
-- LOCALTIMESTAMP    -> Returns the local date and time.
-- AGE()             -> Calculates the difference between dates.
-- EXTRACT()         -> Extracts a specific part from a date.
-- DATE_PART()       -> Alternative to EXTRACT().
-- DATE_TRUNC()      -> Truncates a date/time to a specified precision.
-- INTERVAL          -> Adds or subtracts years, months, days, hours, etc.


-- Q1. Display employees who joined in the current year.

-- Q2. Display employees who joined in the month of January.

-- Q3. Display employees who have completed more than 3 years of service.

-- Q4. Display employees who joined during the year 2022.

-- Q5. Display the month and year in which every employee joined.

-- Q6. Display the first day of the month for every employee's hire date.

-- Q7. Display employees whose work anniversary falls in the current month.

-- Q8. Display the total number of days each employee has worked.

-- Q9. Display employees ordered by experience.

-- Q10. Display employees who joined within the last 30 days.