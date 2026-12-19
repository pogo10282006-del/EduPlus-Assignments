-- Assignment 18: Referential Integrity

-- Q1
CREATE DATABASE IF NOT EXISTS university_integrity_demo;
USE university_integrity_demo;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_fee DECIMAL(10,2)
);

-- Q2
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course_id INT,
    CONSTRAINT fk_student_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Q3
INSERT INTO courses VALUES
(1,'Python',10000),
(2,'SQL',8000),
(3,'Java',12000),
(4,'Machine Learning',20000),
(5,'Data Analytics',15000);

INSERT INTO students VALUES
(1,'Ganesh',1),
(2,'Rahul',2),
(3,'Priya',1),
(4,'Soham',3),
(5,'Neha',2);

-- Q4
SELECT * FROM courses;
SELECT * FROM students;

-- Q5: Expected foreign key error
-- INSERT INTO students VALUES (6,'Amit',100);

-- Q6
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    CONSTRAINT fk_enrollment_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
    CONSTRAINT fk_enrollment_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- Q7
INSERT INTO enrollments VALUES
(1,1,1,'2026-01-10'),
(2,2,2,'2026-02-15'),
(3,3,1,'2026-03-20'),
(4,4,3,'2026-04-12'),
(5,5,2,'2026-05-18');

SELECT * FROM enrollments;

-- Q8: Expected foreign key error
-- DELETE FROM courses WHERE course_id = 1;

-- Q9
CREATE TABLE course_materials (
    material_id INT PRIMARY KEY,
    course_id INT,
    material_name VARCHAR(100),
    CONSTRAINT fk_material_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

-- Q10
INSERT INTO course_materials VALUES
(1,1,'Python Notes'),
(2,2,'SQL Notes'),
(3,3,'Java Notes'),
(4,4,'Machine Learning Notes'),
(5,5,'Data Analytics Notes');

SELECT * FROM course_materials;

-- Q11
ALTER TABLE course_materials
DROP FOREIGN KEY fk_material_course;

ALTER TABLE course_materials
ADD CONSTRAINT fk_material_course
FOREIGN KEY (course_id)
REFERENCES courses(course_id)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Q12
DELETE FROM courses
WHERE course_id = 4;

SELECT * FROM courses;
SELECT * FROM course_materials;

-- Q13
CREATE TABLE faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100),
    course_id INT,
    CONSTRAINT fk_faculty_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

INSERT INTO faculty VALUES
(1,'Prof. Patil',1),
(2,'Prof. Sharma',2),
(3,'Prof. Joshi',3),
(4,'Prof. Jadhav',5),
(5,'Prof. Pawar',1);

-- Q14
ALTER TABLE faculty
DROP FOREIGN KEY fk_faculty_course;

ALTER TABLE faculty
ADD CONSTRAINT fk_faculty_course
FOREIGN KEY (course_id)
REFERENCES courses(course_id)
ON DELETE SET NULL
ON UPDATE CASCADE;

-- Q15
DELETE FROM courses
WHERE course_id = 5;

SELECT * FROM faculty;
SELECT * FROM courses;

-- Q16
UPDATE courses
SET course_id = 10
WHERE course_id = 1;

SELECT * FROM courses;
SELECT * FROM students;
SELECT * FROM enrollments;
SELECT * FROM course_materials;
SELECT * FROM faculty;

-- Q17
CREATE TABLE student_certificates (
    certificate_id INT PRIMARY KEY,
    student_id INT,
    certificate_name VARCHAR(100),
    CONSTRAINT fk_certificate_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- Q18
INSERT INTO student_certificates VALUES
(1,1,'Python Certificate'),
(2,2,'SQL Certificate'),
(3,3,'Python Certificate'),
(4,4,'Java Certificate'),
(5,5,'SQL Certificate');

SELECT * FROM student_certificates;

SELECT s.student_name, c.certificate_name
FROM students s
INNER JOIN student_certificates c
ON s.student_id = c.student_id;

-- Q19
DELETE FROM students
WHERE student_id = 1;

SELECT * FROM students;
SELECT * FROM student_certificates;

-- Q20
SELECT * FROM courses;
SELECT * FROM students;
SELECT * FROM enrollments;
SELECT * FROM course_materials;
SELECT * FROM faculty;
SELECT * FROM student_certificates;