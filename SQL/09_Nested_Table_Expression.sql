-- Assignment 09: Nested Table Expression

-- Q1
CREATE DATABASE IF NOT EXISTS analytics_demo;
USE analytics_demo;

-- Q2
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

-- Q3
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Q4
INSERT INTO customers VALUES
(1, 'Ganesh', 'Pune', '2020-01-10'),
(2, 'Rahul', 'Mumbai', '2021-02-15'),
(3, 'Priya', 'Delhi', '2022-03-20'),
(4, 'Soham', 'Pune', '2020-04-12'),
(5, 'Neha', 'Mumbai', '2023-05-18'),
(6, 'Amit', 'Delhi', '2021-06-25'),
(7, 'Sneha', 'Pune', '2022-07-10'),
(8, 'Aditya', 'Nagpur', '2023-08-15'),
(9, 'Pooja', 'Mumbai', '2024-09-20'),
(10, 'Rohit', 'Delhi', '2025-10-12');

INSERT INTO orders VALUES
(1, 1, 95000, '2023-01-10'),
(2, 1, 80000, '2024-02-15'),
(3, 1, 65000, '2025-03-20'),
(4, 1, 75000, '2026-04-12'),
(5, 2, 45000, '2023-05-18'),
(6, 2, 60000, '2024-06-25'),
(7, 3, 25000, '2023-07-10'),
(8, 4, 100000, '2024-08-15'),
(9, 4, 85000, '2025-09-20'),
(10, 5, 35000, '2024-10-12'),
(11, 6, 55000, '2025-01-10'),
(12, 7, 15000, '2025-02-15'),
(13, 8, 30000, '2025-03-20'),
(14, 9, 40000, '2025-04-12'),
(15, 2, 70000, '2026-05-18');

-- Q5
SELECT c.customer_name, o.order_amount, o.order_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- Q6
SELECT c.customer_name, IFNULL(t.total_orders, 0) AS Total_Orders
FROM customers c
LEFT JOIN (
    SELECT customer_id, COUNT(*) AS total_orders
    FROM orders GROUP BY customer_id
) t ON c.customer_id = t.customer_id;

-- Q7
SELECT c.customer_name, IFNULL(t.total_amount, 0) AS Total_Amount
FROM customers c
LEFT JOIN (
    SELECT customer_id, SUM(order_amount) AS total_amount
    FROM orders GROUP BY customer_id
) t ON c.customer_id = t.customer_id;

-- Q8
SELECT * FROM (
    SELECT c.customer_name, COUNT(o.order_id) AS Total_Orders
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Orders > 2;

-- Q9
SELECT c.city, AVG(o.order_amount) AS Average_Amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- Q10
SELECT c.customer_name,
MAX(o.order_amount) AS Maximum_Amount,
MIN(o.order_amount) AS Minimum_Amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Q11
SELECT * FROM (
    SELECT c.customer_name, SUM(o.order_amount) AS Total_Amount
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Amount > 100000;

-- Q12
SELECT * FROM (
    SELECT c.city, AVG(o.order_amount) AS Average_Amount
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.city
) t
WHERE Average_Amount > 50000;

-- Q13
SELECT * FROM (
    SELECT c.customer_name,
    IFNULL(SUM(o.order_amount), 0) AS Total_Spending
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Spending > (
    SELECT AVG(total) FROM (
        SELECT c.customer_id,
        IFNULL(SUM(o.order_amount), 0) AS total
        FROM customers c
        LEFT JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY c.customer_id
    ) a
);

-- Q14
SELECT * FROM (
    SELECT c.customer_name, COUNT(o.order_id) AS Total_Orders
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_date >= '2023-01-01'
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Orders > 1;

-- Q15
SELECT * FROM (
    SELECT c.customer_name, AVG(o.order_amount) AS Average_Amount
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Average_Amount > 60000
ORDER BY Average_Amount DESC;

-- Q16
SELECT * FROM (
    SELECT c.city, COUNT(o.order_id) AS Total_Orders
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.city
) t
WHERE Total_Orders > (
    SELECT AVG(order_count) FROM (
        SELECT c.city, COUNT(o.order_id) AS order_count
        FROM customers c
        LEFT JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY c.city
    ) a
);

-- Q17
SELECT * FROM (
    SELECT c.customer_name, COUNT(o.order_id) AS Total_Orders
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_amount > 70000
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Orders >= 2;

-- Q18
SELECT * FROM (
    SELECT c.customer_name,
    SUM(o.order_amount) * 1.10 AS Spending_With_Bonus
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Spending_With_Bonus > 150000;

-- Q19
SELECT * FROM (
    SELECT c.customer_name, c.registration_date,
    COUNT(o.order_id) AS Total_Orders
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name, c.registration_date
) t
WHERE registration_date < DATE_SUB(CURDATE(), INTERVAL 3 YEAR)
AND Total_Orders > 3;

-- Q20
SELECT * FROM (
    SELECT c.customer_name,
    COUNT(o.order_id) AS Total_Orders,
    AVG(o.order_amount) AS Average_Amount,
    MAX(o.order_amount) AS Maximum_Amount
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
) t
WHERE Total_Orders >= 2
AND Average_Amount > 50000
AND Maximum_Amount > 90000
ORDER BY Maximum_Amount DESC;