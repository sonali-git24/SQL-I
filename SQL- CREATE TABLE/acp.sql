-- 🚀 Activity: Employee Fraud Check (Beginner Level)

-- 1) Create the Employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept VARCHAR(50),
    role VARCHAR(50),
    salary INT,
    status VARCHAR(20)
);

-- 2) Create the Transactions table
CREATE TABLE transactions (
    txn_id INT PRIMARY KEY,
    employee_id INT,
    amount INT,
    txn_date DATE,
    note VARCHAR(100),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 3) Insert sample data into Employees
INSERT INTO employees VALUES
(101, 'Tarun', 'Sharma', 'Finance', 'Manager', 60000, 'normal'),
(102, 'Anita', 'Verma', 'IT', 'Developer', 45000, 'fraud'),
(103, 'Rohan', 'Mehta', 'HR', 'Executive', 40000, 'normal'),
(104, 'Sneha', 'Patel', 'Finance', 'Clerk', 30000, 'fraud');

-- 4) Insert sample data into Transactions
INSERT INTO transactions VALUES
(201, 101, 12000, '2025-09-01', 'Travel Reimbursement'),
(202, 102, 8000,  '2025-09-02', 'Software Purchase'),
(203, 104, 20000, '2025-09-03', 'Fake Claim'),
(204, 103, 5000,  '2025-09-04', 'Office Supplies');

-- 5) Fetch all employees
SELECT * FROM employees;

-- 6) Fetch all transactions
SELECT * FROM transactions;

-- 7) Show employees marked as fraud
SELECT first_name, last_name, dept, status
FROM employees
WHERE status = 'fraud';

-- 8) Show transactions above 10,000
SELECT txn_id, employee_id, amount, note
FROM transactions
WHERE amount > 10000;

-- 9) Join employees with transactions
SELECT e.first_name, e.last_name, t.amount, t.note
FROM employees e
JOIN transactions t ON e.employee_id = t.employee_id;
