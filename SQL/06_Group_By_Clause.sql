-- Assignment 06: GROUP BY Clause

-- Q1
CREATE DATABASE IF NOT EXISTS company_groupby_demo;

-- Q2
USE company_groupby_demo;

-- Q3
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    job_role VARCHAR(50),
    city VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    experience INT,
    bonus DECIMAL(10,2),
    projects INT,
    incentive DECIMAL(10,2),
    branch VARCHAR(50),
    education VARCHAR(50),
    designation VARCHAR(50)
);

-- Q4
INSERT INTO employees
(employee_name, department, salary, job_role,
city, gender, age, experience, bonus, projects,
incentive, branch, education, designation)
VALUES
('Ganesh','IT',60000,'Developer','Pune','Male',25,3,5000,8,2000,'Pune','BE','Junior'),
('Rahul','HR',40000,'Recruiter','Mumbai','Male',28,5,3000,4,1500,'Mumbai','MBA','Senior'),
('Priya','IT',70000,'Developer','Pune','Female',29,6,7000,10,3000,'Pune','BE','Senior'),
('Soham','Finance',55000,'Analyst','Delhi','Male',27,4,4000,6,1800,'Delhi','MBA','Junior'),
('Neha','HR',45000,'Recruiter','Pune','Female',26,3,3500,5,1600,'Pune','MBA','Junior'),
('Amit','IT',80000,'Manager','Mumbai','Male',35,10,8000,15,4000,'Mumbai','ME','Manager'),
('Sneha','Finance',65000,'Analyst','Delhi','Female',30,7,6000,9,2500,'Delhi','MBA','Senior'),
('Aditya','Sales',35000,'Executive','Pune','Male',24,2,2500,3,1000,'Pune','BBA','Junior'),
('Pooja','Sales',50000,'Executive','Mumbai','Female',28,5,4500,7,2200,'Mumbai','BBA','Senior'),
('Rohit','IT',75000,'Developer','Delhi','Male',32,8,7500,12,3500,'Delhi','BE','Senior');

-- Q5
SELECT * FROM employees;

-- Q6
SELECT department, COUNT(*) AS Total_Employees
FROM employees GROUP BY department;

-- Q7
SELECT department, AVG(salary) AS Average_Salary
FROM employees GROUP BY department;

-- Q8
SELECT department, SUM(salary) AS Total_Salary
FROM employees GROUP BY department;

-- Q9
SELECT department, MAX(salary) AS Highest_Salary
FROM employees GROUP BY department;

-- Q10
SELECT department, MIN(salary) AS Lowest_Salary
FROM employees GROUP BY department;

-- Q11
SELECT job_role, COUNT(*) AS Total_Employees
FROM employees GROUP BY job_role;

-- Q12
SELECT job_role, AVG(salary) AS Average_Salary
FROM employees GROUP BY job_role;

-- Q13
SELECT city, COUNT(*) AS Total_Employees
FROM employees GROUP BY city;

-- Q14
SELECT city, SUM(salary) AS Total_Salary
FROM employees GROUP BY city;

-- Q15
SELECT city, AVG(salary) AS Average_Salary
FROM employees GROUP BY city;

-- Q16
SELECT gender, COUNT(*) AS Total_Employees
FROM employees GROUP BY gender;

-- Q17
SELECT gender, AVG(salary) AS Average_Salary
FROM employees GROUP BY gender;

-- Q18
SELECT gender, SUM(salary) AS Total_Salary
FROM employees GROUP BY gender;

-- Q19
SELECT department, MAX(age) AS Maximum_Age
FROM employees GROUP BY department;

-- Q20
SELECT department, MIN(age) AS Minimum_Age
FROM employees GROUP BY department;

-- Q21
SELECT department, AVG(age) AS Average_Age
FROM employees GROUP BY department;

-- Q22
SELECT department, SUM(experience) AS Total_Experience
FROM employees GROUP BY department;

-- Q23
SELECT department, AVG(experience) AS Average_Experience
FROM employees GROUP BY department;

-- Q24
SELECT department, SUM(bonus) AS Total_Bonus
FROM employees GROUP BY department;

-- Q25
SELECT department, AVG(bonus) AS Average_Bonus
FROM employees GROUP BY department;

-- Q26
SELECT city, MAX(salary) AS Highest_Salary
FROM employees GROUP BY city;

-- Q27
SELECT city, MIN(salary) AS Lowest_Salary
FROM employees GROUP BY city;

-- Q28
SELECT job_role, SUM(salary) AS Total_Salary_Budget
FROM employees GROUP BY job_role;

-- Q29
SELECT job_role, MAX(salary) AS Highest_Salary
FROM employees GROUP BY job_role;

-- Q30
SELECT job_role, MIN(salary) AS Lowest_Salary
FROM employees GROUP BY job_role;

-- Q31
SELECT department, SUM(projects) AS Total_Projects
FROM employees GROUP BY department;

-- Q32
SELECT department, AVG(projects) AS Average_Projects
FROM employees GROUP BY department;

-- Q33
SELECT department, SUM(incentive) AS Total_Incentive
FROM employees GROUP BY department;

-- Q34
SELECT department, AVG(incentive) AS Average_Incentive
FROM employees GROUP BY department;

-- Q35
SELECT branch, COUNT(*) AS Total_Employees
FROM employees GROUP BY branch;

-- Q36
SELECT branch, AVG(salary) AS Average_Salary
FROM employees GROUP BY branch;

-- Q37
SELECT branch, SUM(salary) AS Total_Salary
FROM employees GROUP BY branch;

-- Q38
SELECT education, COUNT(*) AS Total_Employees
FROM employees GROUP BY education;

-- Q39
SELECT education, AVG(salary) AS Average_Salary
FROM employees GROUP BY education;

-- Q40
SELECT education, SUM(salary) AS Total_Salary
FROM employees GROUP BY education;

-- Q41
SELECT department,
SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END)
AS Male_Employees,
SUM(CASE WHEN gender = 'Female' THEN 1 ELSE 0 END)
AS Female_Employees
FROM employees GROUP BY department;

-- Q42
SELECT city, AVG(experience) AS Average_Experience
FROM employees GROUP BY city;

-- Q43
SELECT designation, COUNT(*) AS Total_Employees
FROM employees GROUP BY designation;

-- Q44
SELECT designation, SUM(salary) AS Total_Salary
FROM employees GROUP BY designation;

-- Q45
SELECT designation, AVG(salary) AS Average_Salary
FROM employees GROUP BY designation;

-- Q46
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    selling_price DECIMAL(10,2)
);

INSERT INTO sales
(product_name, category, quantity, selling_price)
VALUES
('Laptop','Electronics',2,50000),
('Mobile','Electronics',5,20000),
('Chair','Furniture',10,2000),
('Table','Furniture',4,5000),
('Laptop','Electronics',3,50000),
('Shirt','Clothing',8,1000),
('Mobile','Electronics',6,20000),
('Jeans','Clothing',7,1500),
('Chair','Furniture',5,2000),
('Keyboard','Electronics',10,1000);

-- Q47
SELECT product_name, SUM(quantity) AS Total_Quantity
FROM sales GROUP BY product_name;

-- Q48
SELECT product_name,
SUM(quantity * selling_price) AS Total_Sales
FROM sales GROUP BY product_name;

-- Q49
SELECT category, AVG(selling_price) AS Average_Price
FROM sales GROUP BY category;

-- Q50
SELECT category, COUNT(*) AS Total_Sales_Records
FROM sales GROUP BY category;