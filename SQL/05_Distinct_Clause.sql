-- Assignment 05: DISTINCT Clause

-- Q1
CREATE DATABASE IF NOT EXISTS student_distinct_demo;

-- Q2
USE student_distinct_demo;

-- Q3
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    course VARCHAR(50),
    city VARCHAR(50),
    fee DECIMAL(10,2)
);

-- Q4
INSERT INTO students (student_name, course, city, fee)
VALUES
('Ganesh', 'Python', 'Pune', 10000),
('Rahul', 'SQL', 'Mumbai', 8000),
('Priya', 'Python', 'Pune', 10000),
('Soham', 'Java', 'Delhi', 12000),
('Ganesh', 'SQL', 'Pune', 8000),
('Neha', 'Java', 'Mumbai', 12000),
('Amit', 'Python', 'Delhi', 10000),
('Rahul', 'SQL', 'Mumbai', 8000),
('Sneha', 'Python', 'Pune', 10000),
('Aditya', 'Java', 'Pune', 12000);

-- Q5
SELECT * FROM students;

-- Q6
SELECT DISTINCT student_name FROM students;

-- Q7
SELECT DISTINCT course FROM students;

-- Q8
SELECT DISTINCT city FROM students;

-- Q9
SELECT DISTINCT student_name, course FROM students;

-- Q10
SELECT DISTINCT city, course FROM students;

-- Q11
SELECT DISTINCT fee FROM students;

-- Q12
SELECT DISTINCT fee + 500 AS Total_Fee
FROM students;

-- Q13
SELECT DISTINCT student_name, fee + 500 AS Total_Fee
FROM students;

-- Q14
SELECT DISTINCT course, fee + 500 AS Total_Fee
FROM students;

-- Q15
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);

-- Q16
INSERT INTO products
(product_name, category, quantity, price)
VALUES
('Laptop', 'Electronics', 2, 50000),
('Mobile', 'Electronics', 3, 20000),
('Chair', 'Furniture', 5, 2000),
('Table', 'Furniture', 2, 5000),
('Laptop', 'Electronics', 2, 50000),
('Shirt', 'Clothing', 4, 1000),
('Mobile', 'Electronics', 3, 20000),
('Jeans', 'Clothing', 5, 1500),
('Chair', 'Furniture', 5, 2000),
('Keyboard', 'Electronics', 3, 1000);

-- Q17
SELECT DISTINCT product_name FROM products;

-- Q18
SELECT DISTINCT category FROM products;

-- Q19
SELECT DISTINCT product_name, category
FROM products;

-- Q20
SELECT DISTINCT quantity * price AS Total_Amount
FROM products;