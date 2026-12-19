-- Assignment 08: Joins

-- Q1
CREATE DATABASE IF NOT EXISTS hospital_join_demo;
USE hospital_join_demo;

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    doctor_id INT,
    consultation_fee DECIMAL(10,2),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Q2
INSERT INTO doctors VALUES
(1, 'Dr. Patil', 'Cardiology'),
(2, 'Dr. Sharma', 'Neurology'),
(3, 'Dr. Joshi', 'Orthopedic'),
(4, 'Dr. Pawar', 'Dermatology'),
(5, 'Dr. Jadhav', 'ENT');

INSERT INTO patients VALUES
(1, 'Ganesh', 1, 3500),
(2, 'Rahul', 2, 2500),
(3, 'Priya', 1, 4000),
(4, 'Soham', 3, 1500),
(5, 'Neha', NULL, 0);

-- Q3
SELECT p.patient_name, d.doctor_name
FROM patients p
INNER JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q4
SELECT p.patient_name, d.doctor_name, p.consultation_fee
FROM patients p
INNER JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q5
SELECT p.*, d.doctor_name, d.specialization
FROM patients p
LEFT JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q6
SELECT d.*, p.patient_name
FROM patients p
RIGHT JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q7
SELECT p.patient_name, d.doctor_name
FROM patients p
LEFT JOIN doctors d ON p.doctor_id = d.doctor_id
UNION
SELECT p.patient_name, d.doctor_name
FROM patients p
RIGHT JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q8
SELECT p.patient_name
FROM patients p
LEFT JOIN doctors d ON p.doctor_id = d.doctor_id
WHERE d.doctor_id IS NULL;

-- Q9
SELECT d.doctor_name
FROM doctors d
LEFT JOIN patients p ON d.doctor_id = p.doctor_id
WHERE p.patient_id IS NULL;

-- Q10
SELECT d.doctor_name, COUNT(p.patient_id) AS Total_Patients
FROM doctors d
LEFT JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

-- Q11
SELECT d.doctor_name,
IFNULL(SUM(p.consultation_fee), 0) AS Total_Fees
FROM doctors d
LEFT JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

-- Q12
SELECT d.doctor_name,
SUM(p.consultation_fee) AS Total_Fees
FROM doctors d
INNER JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.doctor_id, d.doctor_name
HAVING SUM(p.consultation_fee) > 5000;

-- Q13
CREATE TABLE medical_tests (
    test_id INT PRIMARY KEY,
    patient_id INT,
    test_name VARCHAR(100),
    test_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- Q14
INSERT INTO medical_tests VALUES
(1, 1, 'Blood Test', 500),
(2, 1, 'ECG', 1200),
(3, 2, 'MRI', 5000),
(4, 3, 'Blood Test', 500),
(5, 4, 'X-Ray', 1000);

SELECT p.patient_name, m.test_name
FROM patients p
INNER JOIN medical_tests m ON p.patient_id = m.patient_id;

-- Q15
SELECT p.patient_name, d.doctor_name, m.test_name
FROM patients p
INNER JOIN doctors d ON p.doctor_id = d.doctor_id
INNER JOIN medical_tests m ON p.patient_id = m.patient_id;

-- Q16
SELECT p.patient_name, m.test_name, m.test_cost
FROM patients p
LEFT JOIN medical_tests m ON p.patient_id = m.patient_id;

-- Q17
SELECT p.patient_name, COUNT(m.test_id) AS Total_Tests
FROM patients p
INNER JOIN medical_tests m ON p.patient_id = m.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(m.test_id) > 1;

-- Q18
SELECT d.doctor_name, p.patient_name, p.consultation_fee
FROM doctors d
INNER JOIN patients p ON d.doctor_id = p.doctor_id
ORDER BY p.consultation_fee DESC;

-- Q19
SELECT d.doctor_name, p.consultation_fee
FROM doctors d
INNER JOIN patients p ON d.doctor_id = p.doctor_id
WHERE p.consultation_fee = (
    SELECT MAX(consultation_fee) FROM patients
);

-- Q20
SELECT p.patient_name, d.doctor_name,
d.specialization, m.test_name,
p.consultation_fee, m.test_cost
FROM patients p
LEFT JOIN doctors d ON p.doctor_id = d.doctor_id
LEFT JOIN medical_tests m ON p.patient_id = m.patient_id;