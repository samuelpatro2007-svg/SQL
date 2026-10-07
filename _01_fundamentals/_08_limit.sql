select * from _01_fundamentals.employees
limit 3  -- returns the first 3 rows from top


select * from _01_fundamentals.employees
LIMIT 2  -- return 2 rows
OFFSET 3 -- offset will execute first before the LIMIT, it skips the 3 rows, then limit comes into role and gives you the next 3 rows