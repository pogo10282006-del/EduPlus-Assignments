-- Assignment 07: HAVING Clause

-- Q1
CREATE DATABASE IF NOT EXISTS logistics_db;
USE logistics_db;

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100) NOT NULL,
    vehicle_type VARCHAR(60),
    origin_city VARCHAR(60),
    destination_city VARCHAR(60),
    weight_kg DECIMAL(8,2),
    delivery_status VARCHAR(40),
    shipment_date DATE,
    freight_amount DECIMAL(10,2)
);

-- Q2
INSERT INTO shipments
(driver_name, vehicle_type, origin_city,
destination_city, weight_kg, delivery_status,
shipment_date, freight_amount)
VALUES
('Ramesh Kumar','Truck','Pune','Mumbai',520,'Delivered','2024-01-08',18000),
('Suresh Patil','Van','Delhi','Agra',210,'Delivered','2024-01-12',7500),
('Ramesh Kumar','Truck','Mumbai','Delhi',680,'In Transit','2024-01-20',24000),
('Anita Singh','Mini Truck','Chennai','Bangalore',310,'Delivered','2024-02-03',11000),
('Suresh Patil','Van','Agra','Jaipur',190,'Delivered','2024-02-10',6800),
('Ramesh Kumar','Truck','Delhi','Pune',750,'Delivered','2024-02-18',27000),
('Vikram Rao','Truck','Mumbai','Hyderabad',600,'Delayed','2024-03-01',21000),
('Anita Singh','Mini Truck','Bangalore','Chennai',280,'Delivered','2024-03-12',9500),
('Suresh Patil','Van','Jaipur','Delhi',150,'In Transit','2024-03-20',5500),
('Vikram Rao','Truck','Hyderabad','Pune',720,'Delivered','2024-04-02',25500),
('Ramesh Kumar','Truck','Pune','Delhi',810,'Delivered','2024-04-15',29000),
('Anita Singh','Mini Truck','Chennai','Hyderabad',340,'Delivered','2024-04-22',12500),
('Vikram Rao','Truck','Delhi','Mumbai',690,'In Transit','2024-05-05',23000),
('Suresh Patil','Van','Delhi','Agra',230,'Delivered','2024-05-14',8200),
('Ramesh Kumar','Truck','Mumbai','Chennai',770,'Delivered','2024-05-22',28000),
('Anita Singh','Mini Truck','Hyderabad','Bangalore',295,'Delayed','2024-06-03',10000),
('Vikram Rao','Truck','Pune','Delhi',640,'Delivered','2024-06-15',22000),
('Suresh Patil','Van','Agra','Mumbai',175,'Delivered','2024-06-25',6200);

-- Q3
SELECT driver_name, COUNT(*) AS Total_Shipments,
SUM(freight_amount) AS Total_Freight
FROM shipments
WHERE delivery_status != 'Delayed'
GROUP BY driver_name;

-- Q4
SELECT vehicle_type, COUNT(*) AS Total_Shipments
FROM shipments
GROUP BY vehicle_type
HAVING COUNT(*) > 4;

-- Q5
SELECT driver_name, SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY driver_name
HAVING SUM(freight_amount) > 80000;

-- Q6
SELECT vehicle_type, AVG(freight_amount) AS Average_Freight
FROM shipments
GROUP BY vehicle_type
HAVING AVG(freight_amount) > 12000;

-- Q7
SELECT origin_city, SUM(freight_amount) AS Total_Freight,
COUNT(*) AS Total_Shipments
FROM shipments
GROUP BY origin_city
HAVING COUNT(*) >= 3;

-- Q8
SELECT driver_name, COUNT(*) AS Total_Shipments,
SUM(freight_amount) AS Total_Freight
FROM shipments
WHERE delivery_status = 'Delivered'
GROUP BY driver_name
HAVING COUNT(*) > 3
AND SUM(freight_amount) > 70000;

-- Q9
SELECT origin_city, SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY origin_city
HAVING SUM(freight_amount) BETWEEN 20000 AND 80000;

-- Q10
SELECT vehicle_type, COUNT(*) AS Total_Shipments
FROM shipments
GROUP BY vehicle_type
HAVING COUNT(*) IN (4, 5, 6);

-- Q11
SELECT driver_name, MAX(weight_kg) AS Maximum_Weight,
MIN(weight_kg) AS Minimum_Weight
FROM shipments
GROUP BY driver_name
HAVING MAX(weight_kg) - MIN(weight_kg) > 300;

-- Q12
SELECT driver_name,
ROUND(AVG(freight_amount), 2) AS Average_Freight
FROM shipments
GROUP BY driver_name
HAVING ROUND(AVG(freight_amount), 2) > 15000;

-- Q13
SELECT destination_city, COUNT(*) AS Total_Shipments,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY destination_city
HAVING COUNT(*) > 2
OR SUM(freight_amount) > 50000;

-- Q14
SELECT SUM(freight_amount) AS Grand_Total
FROM shipments
HAVING SUM(freight_amount) > 300000;

-- Q15
SELECT driver_name, SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY driver_name
HAVING ABS(SUM(freight_amount) - 80000) <= 5000;

-- Q16
SELECT delivery_status,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY delivery_status
HAVING SUM(freight_amount) > 50000;

-- Q17
SELECT vehicle_type, SUM(weight_kg) AS Total_Weight
FROM shipments
GROUP BY vehicle_type
HAVING SUM(weight_kg) BETWEEN 1000 AND 2500;

-- Q18
SELECT origin_city, SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY origin_city
HAVING CHAR_LENGTH(origin_city) > 4;

-- Q19
SELECT driver_name, SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY driver_name
HAVING Total_Freight > 75000;

-- Q20
SELECT delivery_status, COUNT(*) AS Total_Shipments,
SUM(freight_amount) AS Total_Freight
FROM shipments
WHERE shipment_date BETWEEN '2024-01-01' AND '2024-03-31'
GROUP BY delivery_status
HAVING COUNT(*) > 2;

-- Q21
SELECT driver_name, COUNT(*) AS Total_Shipments
FROM shipments
WHERE vehicle_type = 'Truck'
GROUP BY driver_name
HAVING COUNT(*) > 2;

-- Q22
SELECT origin_city,
AVG(freight_amount) AS Average_Freight
FROM shipments
GROUP BY origin_city
HAVING ROUND(AVG(freight_amount), -3) >= 9000;

-- Q23
SELECT driver_name, vehicle_type,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY driver_name, vehicle_type
HAVING SUM(freight_amount) > 40000;

-- Q24
SELECT IFNULL(driver_name, 'Grand Total') AS Driver,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY driver_name WITH ROLLUP
HAVING SUM(freight_amount) > 20000
OR GROUPING(driver_name) = 1;

-- Q25
SELECT YEAR(shipment_date) AS Shipment_Year,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY YEAR(shipment_date)
HAVING SUM(freight_amount) > 150000;

-- Q26
SELECT driver_name,
COUNT(DISTINCT destination_city) AS Total_Destinations
FROM shipments
WHERE delivery_status = 'Delivered'
GROUP BY driver_name
HAVING COUNT(DISTINCT destination_city) > 2;

-- Q27
SELECT vehicle_type,
SUM(freight_amount) AS Total_Freight
FROM shipments
WHERE delivery_status = 'Delivered'
GROUP BY vehicle_type
HAVING SUM(freight_amount) > 50000;

-- Q28
SELECT MONTH(shipment_date) AS Shipment_Month,
SUM(freight_amount) AS Total_Freight
FROM shipments
GROUP BY MONTH(shipment_date)
HAVING SUM(freight_amount) BETWEEN 40000 AND 100000;

-- Q29
SELECT driver_name,
MAX(freight_amount) AS Highest_Freight
FROM shipments
GROUP BY driver_name
HAVING MAX(freight_amount) > 25000;

-- Q30
SELECT driver_name,
COUNT(*) AS Total_Shipments,
SUM(freight_amount) AS Total_Freight,
ROUND(AVG(freight_amount), 2) AS Average_Freight,
MAX(weight_kg) AS Heaviest_Weight
FROM shipments
GROUP BY driver_name
HAVING Total_Freight > 60000
AND Average_Freight > 14000
ORDER BY Total_Freight DESC;