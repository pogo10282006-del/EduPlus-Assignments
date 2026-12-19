-- Assignment 17: Numeric Functions

-- Q1
CREATE DATABASE IF NOT EXISTS numeric_functions_practice;

-- Q2
USE numeric_functions_practice;

-- Q3
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,3),
    quantity INT,
    discount DECIMAL(5,2)
);

-- Q4
INSERT INTO products
(product_name, price, quantity, discount)
VALUES
('Laptop',55000.567,2,10),
('Mobile',25000.456,3,5),
('Keyboard',1500.789,5,8),
('Mouse',800.345,10,5),
('Monitor',18000.678,2,12),
('Printer',15000.234,3,10),
('Tablet',30000.876,2,15),
('Headphones',2500.567,4,8),
('Speaker',4500.345,5,10),
('Camera',45000.987,2,12);

-- Q5
SELECT * FROM products;

-- Q6
SELECT product_name, price,
price - (price * discount / 100) AS Discounted_Price
FROM products;

-- Q7
SELECT product_name, ROUND(price) AS Rounded_Price
FROM products;

-- Q8
SELECT product_name, ROUND(price, 1) AS Rounded_Price
FROM products;

-- Q9
SELECT product_name, ROUND(price, -1) AS Rounded_Price
FROM products;

-- Q10
SELECT product_name, ROUND(price, -2) AS Rounded_Price
FROM products;

-- Q11
SELECT product_name, price,
CEIL(price) AS Ceiling_Value,
FLOOR(price) AS Floor_Value
FROM products;

-- Q12
SELECT product_name,
POWER(price, 2) AS Square_Value
FROM products;

-- Q13
SELECT product_name,
SQRT(price) AS Square_Root
FROM products;

-- Q14
SELECT product_name,
MOD(price, 2) AS Remainder
FROM products;

-- Q15
CREATE TABLE numeric_values (
    value_id INT PRIMARY KEY AUTO_INCREMENT,
    number_value DECIMAL(10,4),
    second_value DECIMAL(10,4),
    degree_value DECIMAL(10,2),
    radian_value DECIMAL(10,4)
);

-- Q16
INSERT INTO numeric_values
(number_value, second_value, degree_value, radian_value)
VALUES
(10.5678,2,30,0.5236),
(-5.4321,3,45,0.7854),
(0,2,60,1.0472),
(2.3456,4,90,1.5708),
(-8.7654,5,120,2.0944),
(0.5000,2,180,3.1416),
(-0.7500,3,270,4.7124),
(1.0000,4,360,6.2832),
(15.9876,5,15,0.2618),
(7.1234,2,75,1.3090);

-- Q17
SELECT number_value,
ABS(number_value) AS Absolute_Value
FROM numeric_values;

-- Q18
SELECT number_value,
SIGN(number_value) AS Number_Sign
FROM numeric_values;

-- Q19
SELECT number_value, second_value,
MOD(number_value, second_value) AS Mod_Result,
number_value % second_value AS Modulus_Result
FROM numeric_values;

-- Q20
SELECT number_value,
TRUNCATE(number_value, 2) AS Truncated_Value
FROM numeric_values;

-- Q21
SELECT number_value,
TRUNCATE(number_value, 0) AS Truncated_Value
FROM numeric_values;

-- Q22
SELECT number_value,
ROUND(number_value, 2) AS Rounded_Value
FROM numeric_values;

-- Q23
SELECT number_value,
ROUND(number_value) AS Rounded_Integer
FROM numeric_values;

-- Q24
SELECT number_value,
EXP(number_value) AS Exponential_Value
FROM numeric_values;

-- Q25
SELECT number_value,
LN(number_value) AS Natural_Log,
LOG10(number_value) AS Base_10_Log,
LOG(number_value) AS Log_Value
FROM numeric_values
WHERE number_value > 0;

-- Q26
SELECT degree_value,
RADIANS(degree_value) AS Radians_Value,
radian_value,
DEGREES(radian_value) AS Degrees_Value
FROM numeric_values;

-- Q27
SELECT number_value,
SIN(number_value) AS Sine_Value,
COS(number_value) AS Cosine_Value,
TAN(number_value) AS Tangent_Value
FROM numeric_values;

-- Q28
SELECT number_value,
ASIN(number_value) AS Inverse_Sine,
ACOS(number_value) AS Inverse_Cosine,
ATAN(number_value) AS Inverse_Tangent
FROM numeric_values
WHERE number_value BETWEEN -1 AND 1;

-- Q29
SELECT number_value, second_value,
ATAN2(number_value, second_value) AS Angle_Value
FROM numeric_values;

-- Q30
SELECT PI() AS Pi_Value,
POW(5, 3) AS Power_Value;

-- Q31
SELECT RAND() AS Random_Number,
FLOOR(1 + RAND() * 100) AS Random_Integer;

-- Q32
SELECT CONV(25, 10, 2) AS Binary_Value;

-- Q33
SELECT CONV(255, 10, 16) AS Hexadecimal_Value;

-- Q34
SELECT CONV('FF', 16, 10) AS Decimal_Value;

-- Q35
SELECT CRC32('Hello World') AS Checksum_Value;

-- Q36
SELECT GREATEST(10, 25, 45, 15, 30)
AS Greatest_Value;

-- Q37
SELECT LEAST(10, 25, 45, 15, 30)
AS Smallest_Value;

-- Q38
SELECT number_value,
CASE SIGN(number_value)
    WHEN 1 THEN 'Positive'
    WHEN -1 THEN 'Negative'
    ELSE 'Zero'
END AS Number_Type
FROM numeric_values;

-- Q39
SELECT number_value,
CASE
    WHEN number_value >= 0 THEN SQRT(number_value)
    ELSE NULL
END AS Square_Root,
ROUND(number_value, 2) AS Rounded_Value,
POW(number_value, 3) AS Cube_Value,
CASE
    WHEN number_value > 0 THEN LOG(number_value)
    ELSE NULL
END AS Log_Value
FROM numeric_values;

-- Q40
SELECT number_value,
ABS(number_value) AS Absolute_Value,
ROUND(number_value, 2) AS Rounded_Value,
CEIL(number_value) AS Ceiling_Value,
FLOOR(number_value) AS Floor_Value,
POWER(number_value, 2) AS Square_Value
FROM numeric_values;