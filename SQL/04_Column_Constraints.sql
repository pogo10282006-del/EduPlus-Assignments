-- Assignment 04: Column Constraints

-- Q1
CREATE DATABASE IF NOT EXISTS company_constraints_demo;

-- Q2
USE company_constraints_demo;

-- Q3 to Q10
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50) DEFAULT 'IT',
    joining_date DATE DEFAULT (CURRENT_DATE),
    employee_status VARCHAR(20) DEFAULT 'Active',
    gender ENUM('Male', 'Female', 'Other'),
    salary DECIMAL(10,2) CHECK (salary > 0)
);

-- Q11
INSERT INTO employees
(employee_name, email, department, joining_date,
employee_status, gender, salary)
VALUES
('Ganesh', 'ganesh@example.com', 'IT',
'2024-01-10', 'Active', 'Male', 50000),

('Rahul', 'rahul@example.com', 'HR',
'2024-02-15', 'Active', 'Male', 35000),

('Priya', 'priya@example.com', 'Finance',
'2024-03-20', 'Active', 'Female', 45000),

('Soham', 'soham@example.com', 'Sales',
'2024-04-12', 'Active', 'Male', 40000),

('Sneha', 'sneha@example.com', 'IT',
'2024-05-18', 'Active', 'Female', 55000);

SELECT * FROM employees;

-- Q12
INSERT INTO employees
(employee_name, email, gender, salary)
VALUES
('Amit', 'amit@example.com', 'Male', 42000);

SELECT * FROM employees
WHERE employee_name = 'Amit';

-- Q13
INSERT INTO employees
(employee_name, email, department, gender, salary)
VALUES
('Neha', 'neha@example.com', 'HR', 'Female', 38000);

SELECT * FROM employees
WHERE employee_name = 'Neha';

-- Q14
INSERT INTO employees
(employee_name, email, department, gender, salary)
VALUES
('Rohit', 'rohit@example.com', 'Sales', 'Male', 43000);

SELECT * FROM employees
WHERE employee_name = 'Rohit';

-- Q15: NOT NULL constraint error
-- INSERT INTO employees (employee_name, email, salary)
-- VALUES (NULL, 'test@example.com', 30000);

-- Q16: UNIQUE constraint error
-- INSERT INTO employees (employee_name, email, salary)
-- VALUES ('Test', 'ganesh@example.com', 30000);

-- Q17: CHECK constraint error
-- INSERT INTO employees (employee_name, email, salary)
-- VALUES ('Test', 'test2@example.com', -5000);

-- Q18
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO departments (department_name)
VALUES
('IT'),
('HR'),
('Finance'),
('Sales'),
('Marketing');

-- Q19
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    department_id INT,
    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
    ON DELETE CASCADE,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

-- Q20
INSERT INTO employee_details
(employee_id, department_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 1);

SELECT * FROM employee_details;

-- Q21: Invalid employee ID error
-- INSERT INTO employee_details
-- (employee_id, department_id) VALUES (100, 1);

-- Q22: Invalid department ID error
-- INSERT INTO employee_details
-- (employee_id, department_id) VALUES (1, 100);

-- Q23
ALTER TABLE employees
ADD country VARCHAR(50) DEFAULT 'India';

-- Q24
ALTER TABLE employees
ALTER COLUMN department SET DEFAULT 'General';

-- Q25
ALTER TABLE employees
ADD CONSTRAINT max_salary
CHECK (salary <= 100000);

-- Q26: Maximum salary constraint error
-- INSERT INTO employees (employee_name, email, salary)
-- VALUES ('Test', 'test3@example.com', 150000);

-- Q27
ALTER TABLE employees
DROP CHECK max_salary;

-- Q28
DESC employees;

-- Q29
SHOW CREATE TABLE employees;

-- Q30
DELETE FROM employees
WHERE employee_id = 1;

SELECT * FROM employees;
SELECT * FROM employee_details;