-- table will not get modified with these quiries

select first_name
from _03_single_row_functions.employees;

-- Upper
select UPPER(first_name)
from _03_single_row_functions.employees;


select UPPER(first_name) as first_name
from _03_single_row_functions.employees;

select employee_id,UPPER(first_name) as first_name
from _03_single_row_functions.employees;


select employee_id,UPPER(first_name) as first_name, UPPER(last_name) as last_name
from _03_single_row_functions.employees;


-- lower
-- home work


-- INITCAP()

select INITCAP('srinivas raju gaaru')  -- frist letter of every word in the given sentance

select employee_id,INITCAP(first_name) as first_name 
from _03_single_row_functions.employees;

-- mixed case 
select INITCAP('miChal JoHn')


-- length()
select length('Postgresql')  -- postgresql is a dbms

-- trim() removes spaces from both sides
select trim('     jh      on     ');


select remarks, TRIM(remarks)
from _03_single_row_functions.employees;

-- ltrim() -- removes left side spaces

-- rtrim() -- removes right side spaces


-- replace(reference string,old,new)

select replace('     j h    o           n    ',' ','')

select replace ('james@gmail.com', 'gmail','yahoo');

-- substring(string, start, length)

select substring('postgreSQL',1,4)


-- left
select left('postgresql',4);

-- right
select right('postgresql',3)


-- position

select position('sql' in 'postgresql');

select position('@' in 'john@gmail.com');

-- concat
select concat('Jhon',' ', 'smith');