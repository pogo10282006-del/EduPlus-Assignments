-- Assignment 15: EXISTS Clause

-- Q1
CREATE DATABASE IF NOT EXISTS exists_demo_practice;

-- Q2
USE exists_demo_practice;

-- Q3
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

-- Q4
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

-- Q5
INSERT INTO customers VALUES
(1,'Ganesh','Pune'),
(2,'Rahul','Mumbai'),
(3,'Priya','Delhi'),
(4,'Soham','Pune'),
(5,'Neha','Nagpur'),
(6,'Amit','Mumbai'),
(7,'Sneha','Pune'),
(8,'Aditya','Delhi'),
(9,'Pooja','Nashik'),
(10,'Rohit','Solapur');

INSERT INTO orders VALUES
(1,1,15000,'2026-01-10'),
(2,2,25000,'2026-02-15'),
(3,3,12000,'2026-03-20'),
(4,1,35000,'2026-04-12'),
(5,4,18000,'2026-05-18'),
(6,5,22000,'2026-06-25'),
(7,2,30000,'2026-07-10'),
(8,6,16000,'2026-08-15'),
(9,7,28000,'2026-09-20'),
(10,3,19000,'2026-10-12');

-- Q6
SELECT * FROM customers;

-- Q7
SELECT * FROM orders;

-- Q8
SELECT customer_name FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q9
SELECT customer_name FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q10
SELECT customer_id FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q11
SELECT customer_id FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- Q12
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    city VARCHAR(50)
);

-- Q13
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(50),
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

-- Q14
INSERT INTO students VALUES
(1,'Ganesh','Pune'),
(2,'Rahul','Mumbai'),
(3,'Priya','Delhi'),
(4,'Soham','Pune'),
(5,'Neha','Nagpur'),
(6,'Amit','Mumbai'),
(7,'Sneha','Pune'),
(8,'Aditya','Delhi'),
(9,'Pooja','Nashik'),
(10,'Rohit','Solapur');

INSERT INTO enrollments VALUES
(1,1,'Python'),
(2,2,'SQL'),
(3,3,'Java'),
(4,1,'SQL'),
(5,4,'Python'),
(6,5,'Java'),
(7,6,'SQL'),
(8,2,'Python'),
(9,7,'Machine Learning'),
(10,3,'Data Analytics');

-- Q15
SELECT student_name FROM students s
WHERE EXISTS (
    SELECT 1 FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- Q16
SELECT student_name FROM students s
WHERE NOT EXISTS (
    SELECT 1 FROM enrollments e
    WHERE e.student_id = s.student_id
);

-- Q17
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(1,'Laptop',55000),
(2,'Mobile',25000),
(3,'Keyboard',1500),
(4,'Mouse',800),
(5,'Monitor',18000),
(6,'Printer',15000);

-- Q18
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

INSERT INTO sales VALUES
(1,1,2,'2026-01-10'),
(2,2,3,'2026-02-15'),
(3,3,5,'2026-03-20'),
(4,1,1,'2026-04-12'),
(5,4,4,'2026-05-18');

-- Q19
SELECT product_name FROM products p
WHERE EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
);

-- Q20
SELECT product_name FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM sales s
    WHERE s.product_id = p.product_id
);