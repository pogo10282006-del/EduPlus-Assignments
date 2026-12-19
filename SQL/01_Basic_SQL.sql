-- Assignment 01: Basic SQL

-- Q1
-- Assignment_Connection created in MySQL Workbench.

-- Q2
CREATE DATABASE IF NOT EXISTS Assignment1_db;
SHOW DATABASES LIKE 'Assignment1_db';

-- Q3
SHOW DATABASES;
USE Assignment1_db;

-- Q4
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    age INT,
    email VARCHAR(150)
);

-- Q5
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    duration_weeks INT,
    fee DECIMAL(8,2)
);

-- Q6
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE
);

-- Q7
DESC students;

-- Q8
DESC courses;

-- Q9
SELECT * FROM students;

-- Q10
SELECT course_name, fee FROM courses;

-- Q11
INSERT INTO students (full_name, age, email)
VALUES
('Ganesh', 20, 'ganesh@example.com'),
('Rahul', 21, 'rahul@example.com'),
('Soham', 20, 'soham@example.com'),
('Aditya', 19, 'aditya@example.com');

-- Q12
INSERT INTO courses (course_name, duration_weeks, fee)
VALUES
('Python', 8, 10000),
('Data Science', 16, 20000),
('Web Development', 12, 15000);

-- Q13
ALTER TABLE students
ADD phone_number VARCHAR(15);

DESC students;

-- Q14
ALTER TABLE students
ADD gender VARCHAR(10) AFTER age;

-- Q15
UPDATE students
SET age = 22
WHERE student_id = 2;

SELECT * FROM students
WHERE student_id = 2;

-- Q16
UPDATE courses
SET fee = 25000.00
WHERE course_id = 2
AND course_name = 'Data Science';

SELECT * FROM courses
WHERE course_name = 'Data Science';

-- Q17
ALTER TABLE students
RENAME COLUMN full_name TO student_name;

DESC students;

-- Q18
ALTER TABLE courses
RENAME COLUMN duration_weeks TO course_duration;

-- Q19
ALTER TABLE students
MODIFY phone_number VARCHAR(20);

-- Q20
ALTER TABLE students
MODIFY age TINYINT;

DESC students;