-- Assignment 02: SELECT Clause

-- Q1
CREATE DATABASE IF NOT EXISTS company_training;
USE company_training;

-- Q2
CREATE TABLE staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

-- Q3
INSERT INTO staff
(first_name, last_name, department, salary, joining_date)
VALUES
('Ganesh', 'Panhalkar', 'IT', 55000, '2024-01-10'),
('Rahul', 'Patil', 'HR', 35000, '2024-02-15'),
('Priya', 'Sharma', 'Finance', 45000, '2023-06-20'),
('Soham', 'Dhume', 'IT', 60000, '2024-01-10'),
('Neha', 'Joshi', 'Sales', 40000, '2025-03-12'),
('Aditya', 'Jadhav', 'HR', 38000, '2025-04-18');

-- Q4
SELECT * FROM staff;

-- Q5
SELECT first_name, department FROM staff;

-- Q6
SELECT last_name, salary, joining_date FROM staff;

-- Q7
SELECT staff_id AS Employee_ID,
first_name AS Employee_Name
FROM staff;

-- Q8
SELECT department AS Department_Name,
salary AS Monthly_Salary
FROM staff;

-- Q9
SELECT CONCAT(first_name, ' ', last_name)
AS Full_Name FROM staff;

-- Q10
SELECT CONCAT(first_name, ' ', last_name)
AS Full_Name, salary FROM staff;

-- Q11
SELECT first_name, 'Active' AS Employment_Status
FROM staff;

-- Q12
SELECT department, 'Pune' AS Company_Location
FROM staff;

-- Q13
SELECT first_name, '2026-2027' AS Financial_Year
FROM staff;

-- Q14
SELECT salary, salary * 0.15 AS Additional_Amount
FROM staff;

-- Q15
SELECT salary, salary * 0.20 AS Additional_Amount
FROM staff;

-- Q16
SELECT UPPER(department) AS Department
FROM staff;

-- Q17
SELECT first_name, UPPER(department) AS Department
FROM staff;

-- Q18
SELECT CONCAT(first_name, ' ', last_name)
AS Full_Name, department
FROM staff;

-- Q19
SELECT CONCAT(first_name, ' ', last_name)
AS Employee_Name,
joining_date AS Date_of_Joining
FROM staff;

-- Q20
SELECT salary, salary * 0.08 AS Incentive
FROM staff;

-- Q21
SELECT DISTINCT department FROM staff;

-- Q22
SELECT DISTINCT joining_date FROM staff;

-- Q23
SELECT staff_id AS Employee_ID,
CONCAT(first_name, ' ', last_name) AS Full_Name,
department AS Department_Name
FROM staff;

-- Q24
SELECT first_name, last_name,
'Member of the organization' AS Message
FROM staff;

-- Q25
SELECT first_name, salary,
salary * 0.12 AS Annual_Bonus
FROM staff;

-- Q26
SELECT UPPER(department) AS Department,
'2026-2027' AS Financial_Year
FROM staff;

-- Q27
SELECT CONCAT(first_name, ' ', last_name)
AS Full_Name, joining_date
FROM staff;

-- Q28
SELECT first_name AS Name,
last_name AS Surname,
department AS Department_Name,
salary AS Employee_Salary
FROM staff;

-- Q29
SELECT salary, salary * 0.05 AS Calculated_Amount
FROM staff;

-- Q30
CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO faculty
(first_name, last_name, department, salary)
VALUES
('Amit', 'Patil', 'Computer', 50000),
('Sneha', 'Joshi', 'IT', 45000),
('Rohit', 'Sharma', 'Mechanical', 55000),
('Pooja', 'Jadhav', 'Computer', 48000),
('Vikas', 'Pawar', 'Civil', 40000);

-- Q30(a)
SELECT * FROM faculty;

-- Q30(b)
SELECT first_name, department FROM faculty;

-- Q30(c)
SELECT faculty_id AS Teacher_ID,
first_name AS Teacher_Name
FROM faculty;

-- Q30(d)
SELECT CONCAT(first_name, ' ', last_name)
AS Full_Name FROM faculty;

-- Q30(e)
SELECT first_name, 'Permanent' AS Status
FROM faculty;

-- Q30(f)
SELECT salary, salary * 0.10 AS Bonus
FROM faculty;

-- Q30(g)
SELECT UPPER(department) AS Department
FROM faculty;

-- Q30(h)
SELECT DISTINCT department FROM faculty;