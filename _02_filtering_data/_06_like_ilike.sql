-- 1. % (percentile)
-- Q : names starts with j
SELECT * 
FROM _02_filtering.employees
where first_name like 'j%';   -- case sensitivity is followed strictly


-- Q : names starts with j or J
SELECT * 
FROM _02_filtering.employees
where (first_name like 'j%') or (first_name like 'J%');


-- Q : names ends with n
SELECT * 
FROM _02_filtering.employees
where first_name like '%n';


-- Q : names that contain 'oh'
SELECT * 
FROM _02_filtering.employees
where first_name like '%oh%';  -- anything - oh - anything


-- Q : exact 'vineeth'
SELECT * 
FROM _02_filtering.employees
where first_name like 'vineeth';


-- 2. _ underscore

-- Q : Each underscore is one mandantory character

SELECT * 
FROM _02_filtering.employees
where first_name like 'j___';  -- j and 3 undescores => after j , 3 characters must be present


-- Q : i need the first names whose size is exaclty 5 charaters

SELECT * 
FROM _02_filtering.employees
where first_name like '_____';




-- 3. combinations (% and _)

-- Q : names start with v and has atleast 3 characters
SELECT * 
FROM _02_filtering.employees
where first_name like 'j___%';



----------------------------------------------------------------
-- Ilike

-- Q : names start with 'j'

SELECT * 
FROM _02_filtering.employees
where first_name ilike 'JOHN';   -- case sensitivity restriction imposed by like is released by ilike


-- Q : 
SELECT * 
FROM _02_filtering.employees
where email ilike '%gmail.com'; 


-- Q : 
SELECT * 
FROM _02_filtering.employees
where phone ilike '98%';    -- for exact 10 digits phone numbers : '99________'



/*
 * never forget the quotes for patterns '%j'
 * 
 * 
 * 
 */
