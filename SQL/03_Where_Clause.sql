-- Assignment 03: WHERE Clause

-- Q1
CREATE DATABASE IF NOT EXISTS Assignment_3;

-- Q2
USE Assignment_3;

-- Q3
CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    salary DECIMAL(10,2),
    department VARCHAR(50),
    hire_date DATE
);

-- Q4
CREATE TABLE students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(100),
    marks INT,
    city VARCHAR(50),
    date_of_birth DATE
);

-- Q5
INSERT INTO employees
(name, age, salary, department, hire_date)
VALUES
('Amit', 25, 45000, 'IT', '2024-01-10'),
('Rahul', 28, 35000, 'HR', '2024-06-15'),
('Priya', 35, 75000, 'Finance', '2023-03-20'),
('Aditya', 30, 65000, 'Sales', CURDATE()),
('Sneha', 27, 55000, 'Marketing',
DATE_SUB(CURDATE(), INTERVAL 30 DAY));

-- Q6
INSERT INTO students VALUES
(1, 'Ganesh', 85, 'Pune', '2006-10-10'),
(2, 'Rahul Kumar', 72, 'Mumbai', '2007-05-15'),
(3, 'Amit Kumar', 92, 'Delhi', '2006-08-20');

-- Q7
SELECT * FROM employees
WHERE department = 'HR';

-- Q8
SELECT * FROM students
WHERE marks > 75;

-- Q9
SELECT * FROM employees
WHERE salary < 50000;

-- Q10
SELECT * FROM employees
WHERE department = 'Finance' AND age > 30;

-- Q11
SELECT * FROM students
WHERE city = 'Mumbai' OR marks > 80;

-- Q12
SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 70000;

-- Q13
SELECT * FROM students
WHERE marks BETWEEN 60 AND 90;

-- Q14
SELECT * FROM employees
WHERE department IN ('IT', 'HR', 'Sales');

-- Q15
SELECT * FROM students
WHERE city IN ('Delhi', 'Pune', 'Chennai');

-- Q16
SELECT * FROM employees
WHERE name LIKE 'A%';

-- Q17
SELECT * FROM students
WHERE name LIKE '%kumar%';

-- Q18
SELECT * FROM employees
WHERE department LIKE '%ing';

-- Q19
SELECT * FROM employees
WHERE hire_date < CURDATE();

-- Q20
SELECT * FROM employees
WHERE hire_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 90 DAY)
AND CURDATE();

-- Q21
SELECT name,
DATEDIFF(CURDATE(), hire_date) AS Days_Worked
FROM employees;

-- Q22
SELECT UPPER(name) AS Student_Name, marks
FROM students;

-- Q23
SELECT name, ROUND(salary, -3) AS Rounded_Salary
FROM employees;

-- Q24
SELECT name, salary / 12 AS Monthly_Salary
FROM employees;

-- Q25
SELECT * FROM employees
WHERE salary / 12 > 5000;

-- Q26
SELECT name, age * 100 AS Score
FROM employees;

-- Q27
SELECT name, marks,
marks >= 50 AS Result
FROM students;

-- Q28
SELECT name, salary,
salary > 40000 AS Salary_Result
FROM employees;

-- Q29
SELECT * FROM students
WHERE date_of_birth <
DATE_SUB(CURDATE(), INTERVAL 18 YEAR);

-- Q30
SELECT name, department,
salary * 1.1 > 55000 AS Result
FROM employees;