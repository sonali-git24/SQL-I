-- File: employee_analysis.sql

-- 1. Create a table to store employee details
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT,
    job_title VARCHAR(50),
    salary DECIMAL(10, 2),
    joining_date DATE
);

-- 2. Insert sample data into the employees table
INSERT INTO employees (employee_id, employee_name, department_id, job_title, salary, joining_date) VALUES
(1, 'Harsh', 101, 'Manager', 75000, '2020-01-15'),
(2, 'Riya', 102, 'Developer', 60000, '2021-03-22'),
(3, 'Amit', 101, 'Analyst', 50000, '2019-07-10'),
(4, 'Sneha', 103, 'HR', 55000, '2022-06-01'),
(5, 'Vikram', 102, 'Developer', 62000, '2021-09-18'),
(6, 'Pooja', 103, 'HR', 53000, '2020-11-25'),
(7, 'Rahul', 101, 'Manager', 78000, '2018-05-30');

-- 3. Fetch all employee details
SELECT *
FROM employees;

-- 4. Filter employees with salary greater than 60000
SELECT *
FROM employees
WHERE salary > 60000
ORDER BY salary DESC;

-- 5. Sort employees by department and then by salary
SELECT *
FROM employees
ORDER BY department_id, salary DESC;

-- 6. Aggregate data for overall salary analysis
SELECT
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary,
    COUNT(*) AS total_employees
FROM employees;

-- 7. Aggregate data per department
SELECT
    department_id,
    COUNT(employee_id) AS num_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary
FROM employees
GROUP BY department_id
ORDER BY department_id;

-- 8. Filter employees joined after 2020
SELECT *
FROM employees
WHERE joining_date > '2020-01-01'
ORDER BY joining_date;
