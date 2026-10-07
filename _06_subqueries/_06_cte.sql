-- CTE ( common table expression) : gives a temporary name to a query resulting in a temporary named table
-- temporary : table is not phisically available in your schema


-- Q1 : create a CTE containing all employees

-- step : 1
select *
from _06_subqueries.employees;


with myown_table as (
	select *
	from _06_subqueries.employees
)
select *
from myown_table;


-- Q2 : emp earning above the average salary
with avg_salary as (
	select avg(salary) as avgSalary
	from _06_subqueries.employees
)
select  employee_id,
		first_name,
		salary
from _06_subqueries.employees
where salary > (
	select avgSalary
	from avg_salary
);



-- Q3: multiple cte's

select 	department_id,
		avg(salary) as avg_salary
from _06_subqueries.employees
group by department_id; 


select 	department_id,
		avg(salary) as avg_salary
from _06_subqueries.employees
where department_id is not NULL
group by department_id;


-- i need employees with good salaries (>60,000)
select  employee_id,
		first_name,
		salary,
		department_id
from _06_subqueries.employees
where salary > 60000 and department_id is not null;



with my_dept_salary as (
	select 	department_id,
			avg(salary) as avg_salary
	from _06_subqueries.employees
	where department_id is not NULL
	group by department_id
),
high_salaries as (
	select  employee_id,
			first_name,
			salary,
			department_id
	from _06_subqueries.employees
	where salary > 60000 and department_id is not null
)
select  h.first_name,
		h.salary,
		d.avg_salary
from high_salaries as h
inner join my_dept_salary d
on h.department_id = d.department_id;
