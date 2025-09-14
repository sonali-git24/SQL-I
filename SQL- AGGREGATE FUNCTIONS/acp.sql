-- File: employee_aggregates_full.sql

-- 1. Create the employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10, 2)
);

-- 2. Insert sample data into employees table
INSERT INTO employees (employee_id, employee_name, department_id, salary) VALUES
(1, 'Rita', 101, 50000),
(2, 'Sam', 102, 60000),
(3, 'John', 101, 55000),
(4, 'Lucy', 103, 70000),
(5, 'Mike', 102, 65000),
(6, 'Anna', 103, 72000),
(7, 'Tom', 101, 48000);

-- 3. Fetch aggregate data
SELECT 
    SUM(salary) AS total_salary,        -- Total salary of all employees
    AVG(salary) AS average_salary,      -- Average salary
    COUNT(DISTINCT department_id) AS total_departments,  -- Count of unique departments
    MIN(salary) AS minimum_salary,      -- Minimum salary
    MAX(salary) AS maximum_salary       -- Maximum salary
FROM 
    employees;

-- Optional: Aggregate data per department
SELECT
    department_id,
    COUNT(employee_id) AS num_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM
    employees
GROUP BY
    department_id
ORDER BY
    department_id;
