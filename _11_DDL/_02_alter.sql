-- Alter : changes the table structure of an existing table,
-- it cannot create table on its own

-- 1. add column
alter table _11_ddl.employees
add column phone_number varchar(15);


-- 2. add column with defaults
alter table _11_ddl.employees 
add column country varchar(50)
default 'India';

-- 3. rename a column
alter table _11_ddl.employees 
rename column phone_number to mobile_number;

-- 4. change the data type
alter table _11_ddl.employees 
alter column first_name type varchar(100);


-- 5. drop the defaults (output mismatch)
alter table _11_ddl.employees 
alter column salary drop default;


-- 6. droping a particular column

alter table _11_ddl.employees 
drop column mobile_number;

-- optional   ( can be used in MYSQL)
/*

alter table _11_ddl.employees 
add column login_time varchar(50) after mobile_number;

*/


