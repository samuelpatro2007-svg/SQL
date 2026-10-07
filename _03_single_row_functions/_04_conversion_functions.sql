-- from string to int,decimals

select cast('100' as integer);

select cast('123456789123456' as bigint);

select cast('100.67' as numeric);


-- from numericals to string
select cast (100 as TEXT);

select cast('2026-01-01' as Date);

select cast('2026-01-01 21:40:42' as timestamp);


-- convert salary column to integers
select employee_id,
		first_name,
		salary,
		cast(salary as integer) as integral_salary_figure
from _03_single_row_functions.employees;


-- alternate (::)  (Type cast operator) (postgresql specific) 
select '100'::integer;
		 
-- working difference between cast and :: is ZERO


-- to_char

select current_date;

select to_char(current_date,'DD/MM/YYYY');

select to_char(current_date,'day');  -- to know the exact day


select to_char(current_date,'month');

select to_char(current_date,'mon');

select to_char(current_date,'MM');

select to_char(current_date,'YY');

select to_char(current_date,'YYYY');

-- to_date

select to_date('13-07-2026','DD-MM-YYYY');

select to_date('15-August-1947','DD/month/YYYY');

select to_date('12 August 2047','DD month YYYY');

-- task :  convert employee joining date stored as text



-- to_number
select to_number('12345', '99999');

select to_number('12345.67', '99911.11');

select to_number('12345.67', '99999.11');

select to_number('12345.67', '99999.99');	

select to_number('12,345.67', '99,999.99');  -- converts comma separators also


		
		
		
		
