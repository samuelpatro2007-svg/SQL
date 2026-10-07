-- insert  : is for adding rows

-- add the values along with the column names

-- 1. adding single row
insert into _12_dml.employees (
	employee_id,
	first_name,
	salary,
	department_id,
	job_title,
	hire_date
)
values(
	11,
	'raju',
	97000,
	103,
	'Software Engineer',
	'2026-11-22'
);



-- 2. adding multiple rows


insert into _12_dml.employees (
	employee_id,
	first_name,
	salary,
	department_id,
	job_title,
	hire_date
)
values
	(12,'jaswanth',95000,105,'Software Engineer','2026-12-27'),
	(13,'surendra',105000,104,'Sales','2026-10-24');







