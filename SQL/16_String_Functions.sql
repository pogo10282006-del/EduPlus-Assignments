-- Assignment 16: String Functions

-- Q1
CREATE DATABASE IF NOT EXISTS string_functions_practice;

-- Q2
USE string_functions_practice;

-- Q3
CREATE TABLE messages (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    message_text VARCHAR(200)
);

-- Q4
INSERT INTO messages (message_text)
VALUES
('Hello World'),
('Welcome to Python'),
('Learn SQL Programming'),
('Good Morning'),
('Database Management'),
('  Hello Ganesh'),
('Python Programming  '),
('Pune,Mumbai,Delhi'),
('Computer Engineering'),
('Practice Makes Perfect');

-- Q5
SELECT * FROM messages;

-- Q6
SELECT message_text,
LEFT(message_text, 4) AS First_Four
FROM messages;

-- Q7
SELECT message_text,
RIGHT(message_text, 5) AS Last_Five
FROM messages;

-- Q8
SELECT message_text,
LOCATE('Python', message_text) AS Word_Position
FROM messages;

-- Q9
SELECT message_text,
INSTR(message_text, 'Python') AS Word_Position
FROM messages;

-- Q10
SELECT message_text,
POSITION('Python' IN message_text) AS Word_Position
FROM messages;

-- Q11
SELECT message_text,
REVERSE(message_text) AS Reversed_Text
FROM messages;

-- Q12
SELECT message_text,
LPAD(message_text, 30, '*') AS Left_Padded
FROM messages;

-- Q13
SELECT message_text,
RPAD(message_text, 30, '*') AS Right_Padded
FROM messages;

-- Q14
SELECT message_text,
LTRIM(message_text) AS Trimmed_Text
FROM messages;

-- Q15
SELECT message_text,
RTRIM(message_text) AS Trimmed_Text
FROM messages;

-- Q16
SELECT message_text,
CHAR_LENGTH(message_text) AS Total_Characters,
LENGTH(message_text) AS Total_Bytes
FROM messages;

-- Q17
SELECT message_text,
REPEAT(message_text, 3) AS Repeated_Text
FROM messages;

-- Q18
SELECT CONCAT('Hello', SPACE(1), 'Ganesh')
AS Combined_Text;

-- Q19
SELECT FIELD('SQL', 'Python', 'SQL', 'Java')
AS Value_Position;

-- Q20
SELECT FIND_IN_SET('Mumbai', 'Pune,Mumbai,Delhi')
AS Value_Position;

-- Q21
SELECT ELT(2, 'Python', 'SQL', 'Java')
AS Second_Value;

-- Q22
SELECT MAKE_SET(5, 'Python', 'SQL', 'Java')
AS Selected_Values;

-- Q23
SELECT message_text,
INSERT(message_text, 1, 4, 'NEW') AS Modified_Text
FROM messages;

-- Q24
SELECT CONCAT_WS(' ', 'Ganesh', 'Kantilal', 'Panhalkar')
AS Full_Name;

-- Q25
SELECT
SUBSTRING_INDEX('Pune,Mumbai,Delhi', ',', 1)
AS Before_Delimiter,
SUBSTRING_INDEX('Pune,Mumbai,Delhi', ',', -1)
AS After_Delimiter;

-- Q26
SELECT message_text,
QUOTE(message_text) AS Quoted_Text
FROM messages;

-- Q27
SELECT message_text,
CONVERT(message_text USING utf8mb4) AS UTF8_Text
FROM messages;

-- Q28
SELECT CAST('12345' AS SIGNED) AS Integer_Value;

-- Q29
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO employees
(first_name, last_name, department, email)
VALUES
('Ganesh','Panhalkar','IT','ganesh@example.com'),
('Rahul','Patil','HR','rahul@example.com'),
('Priya','Sharma','Finance','priya@example.com'),
('Soham','Dhume','IT','soham@example.com'),
('Neha','Joshi','Sales','neha@example.com'),
('Amit','Jadhav','Marketing','amit@example.com');

-- Q30(a)
SELECT UPPER(first_name) AS Uppercase_Name
FROM employees;

-- Q30(b)
SELECT LOWER(department) AS Lowercase_Department
FROM employees;

-- Q30(c)
SELECT CONCAT(first_name, ' ', last_name) AS Full_Name
FROM employees;

-- Q30(d)
SELECT CHAR_LENGTH(first_name) AS Name_Length
FROM employees;

-- Q30(e)
SELECT SUBSTRING_INDEX(email, '@', 1) AS Username
FROM employees;