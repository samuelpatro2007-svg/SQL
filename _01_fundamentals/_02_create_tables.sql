Create TABLE _01_fundamentals.employees (
    employee_id         INTEGER,   -- pure integers without doubles
    first_name          varchar(50),
    last_name           varchar(50),
    department          varchar(50), -- used for strings
    salary              numeric(8,2),  -- here, 8 is the total number of digit it can hold, 2 is the decimal digits
                                      -- it can hold                             
    hire_date           date
);