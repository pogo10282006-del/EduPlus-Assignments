-- Assignment 19: Replacing NULL

-- Q1
CREATE DATABASE IF NOT EXISTS employee_null_demo;

-- Q2
USE employee_null_demo;

-- Q3
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Q4
INSERT INTO employees
(employee_name, department, salary)
VALUES
('Ganesh','IT',55000),
('Rahul','HR',35000),
('Priya',NULL,45000),
('Soham','Finance',NULL),
('Neha',NULL,NULL),
('Amit','Sales',40000),
('Sneha','IT',60000),
('Aditya',NULL,30000),
('Pooja','Marketing',NULL),
('Rohit','Finance',50000);

-- Q5
SELECT * FROM employees;

-- Q6
SELECT employee_name,
IFNULL(department, 'Not Assigned') AS Department
FROM employees;

-- Q7
SELECT employee_name,
IFNULL(salary, 0) AS Salary
FROM employees;

-- Q8
SELECT employee_name,
IFNULL(department, 'Not Assigned') AS Department,
IFNULL(salary, 0) AS Salary
FROM employees;

-- Q9
SELECT employee_name,
COALESCE(department, 'Not Assigned') AS Department
FROM employees;

-- Q10
SELECT employee_name,
COALESCE(salary, 0) AS Salary
FROM employees;

-- Q11
SELECT employee_name,
COALESCE(department, 'Not Assigned') AS Department,
COALESCE(salary, 0) AS Salary
FROM employees;

-- Q12
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    course VARCHAR(50),
    marks DECIMAL(5,2)
);

-- Q13
INSERT INTO students
(student_name, course, marks)
VALUES
('Ganesh','Python',85),
('Rahul','SQL',75),
('Priya',NULL,90),
('Soham','Java',NULL),
('Neha',NULL,NULL),
('Amit','Python',80),
('Sneha','SQL',95),
('Aditya',NULL,65),
('Pooja','Machine Learning',NULL),
('Rohit','Data Analytics',78);

-- Q14
SELECT student_name,
IFNULL(course, 'Not Enrolled') AS Course
FROM students;

-- Q15
SELECT student_name,
IFNULL(marks, 0) AS Marks
FROM students;

-- Q16
SELECT student_name,
COALESCE(course, 'Not Enrolled') AS Course,
COALESCE(marks, 0) AS Marks
FROM students;

-- Q17
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Q18
INSERT INTO products
(product_name, category, price)
VALUES
('Laptop','Electronics',55000),
('Mobile','Electronics',25000),
('Chair',NULL,3000),
('Table','Furniture',NULL),
('Keyboard',NULL,NULL),
('Mouse','Electronics',800),
('Shirt','Clothing',1500),
('Jeans',NULL,2000),
('Monitor','Electronics',NULL),
('Sofa','Furniture',40000);

-- Q19
SELECT product_name,
IFNULL(category, 'Not Categorized') AS Category
FROM products;

-- Q20
SELECT product_name,
COALESCE(category, 'Not Categorized') AS Category,
COALESCE(price, 0) AS Price
FROM products;