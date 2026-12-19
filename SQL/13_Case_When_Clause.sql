-- Assignment 13: CASE WHEN Clause

-- Q1
CREATE DATABASE IF NOT EXISTS case_when_demo;
USE case_when_demo;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Q2
INSERT INTO products
(product_name, category, price)
VALUES
('Laptop','Electronics',85000),
('Mobile','Electronics',45000),
('Television','Electronics',55000),
('Sofa','Furniture',40000),
('Bed','Furniture',28000),
('Chair','Furniture',12000),
('Jacket','Clothing',5000),
('Jeans','Clothing',2500),
('Washing Machine','Electronics',35000),
('Watch','Accessories',18000);

-- Q3
SELECT * FROM products;

-- Q4
SELECT product_name, price FROM products;

-- Q5
SELECT price,
CASE
    WHEN price >= 50000 THEN 'Premium'
    WHEN price >= 20000 THEN 'Mid Range'
    ELSE 'Budget'
END AS Price_Category
FROM products;

-- Q6
SELECT product_name, price,
CASE
    WHEN price >= 50000 THEN 'Premium'
    WHEN price >= 20000 THEN 'Mid Range'
    ELSE 'Budget'
END AS Price_Category
FROM products;

-- Q7
SELECT product_name, price,
CASE
    WHEN price >= 75000 THEN 'Luxury'
    WHEN price >= 40000 THEN 'Premium'
    WHEN price >= 15000 THEN 'Standard'
    ELSE 'Budget'
END AS Price_Category
FROM products;

-- Q8
SELECT
CASE
    WHEN price >= 75000 THEN 'Luxury'
    WHEN price >= 40000 THEN 'Premium'
    WHEN price >= 15000 THEN 'Standard'
    ELSE 'Budget'
END AS Price_Category,
COUNT(*) AS Total_Products
FROM products
GROUP BY Price_Category;

-- Q9
SELECT
CASE
    WHEN price >= 75000 THEN 'Luxury'
    WHEN price >= 40000 THEN 'Premium'
    WHEN price >= 15000 THEN 'Standard'
    ELSE 'Budget'
END AS Price_Category,
AVG(price) AS Average_Price
FROM products
GROUP BY Price_Category;

-- Q10
SELECT product_name, Price_Category, price
FROM (
    SELECT product_name, price, Price_Category,
    RANK() OVER (
        PARTITION BY Price_Category ORDER BY price DESC
    ) AS price_rank
    FROM (
        SELECT product_name, price,
        CASE
            WHEN price >= 75000 THEN 'Luxury'
            WHEN price >= 40000 THEN 'Premium'
            WHEN price >= 15000 THEN 'Standard'
            ELSE 'Budget'
        END AS Price_Category
        FROM products
    ) t
) r
WHERE price_rank = 1;

-- Q11
SELECT product_name, Price_Category, price
FROM (
    SELECT product_name, price, Price_Category,
    RANK() OVER (
        PARTITION BY Price_Category ORDER BY price ASC
    ) AS price_rank
    FROM (
        SELECT product_name, price,
        CASE
            WHEN price >= 75000 THEN 'Luxury'
            WHEN price >= 40000 THEN 'Premium'
            WHEN price >= 15000 THEN 'Standard'
            ELSE 'Budget'
        END AS Price_Category
        FROM products
    ) t
) r
WHERE price_rank = 1;

-- Q12(a)
SELECT product_name, category,
CASE
    WHEN category = 'Electronics' THEN 'Technology'
    WHEN category = 'Furniture' THEN 'Home'
    WHEN category = 'Clothing' THEN 'Fashion'
    ELSE 'Other'
END AS Category_Group
FROM products;

-- Q12(b)
SELECT
CASE
    WHEN category = 'Electronics' THEN 'Technology'
    WHEN category = 'Furniture' THEN 'Home'
    WHEN category = 'Clothing' THEN 'Fashion'
    ELSE 'Other'
END AS Category_Group,
COUNT(*) AS Total_Products
FROM products
GROUP BY Category_Group;

-- Q13
SELECT product_name, price,
CASE
    WHEN price >= 30000 THEN 'Expensive'
    ELSE 'Affordable'
END AS Price_Status
FROM products;

-- Q14
SELECT
CASE
    WHEN price >= 30000 THEN 'Expensive'
    ELSE 'Affordable'
END AS Price_Status,
COUNT(*) AS Total_Products
FROM products
GROUP BY Price_Status;

-- Q15
SELECT
CASE
    WHEN price >= 30000 THEN 'Expensive'
    ELSE 'Affordable'
END AS Price_Status,
AVG(price) AS Average_Price
FROM products
GROUP BY Price_Status;

-- Q16
SELECT product_name, price,
CASE
    WHEN price >= 50000 THEN 'High Value'
    WHEN price >= 20000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Value_Category
FROM products;

-- Q17
SELECT
CASE
    WHEN price >= 50000 THEN 'High Value'
    WHEN price >= 20000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Value_Category,
COUNT(*) AS Total_Products
FROM products
GROUP BY Value_Category;

-- Q18
SELECT
CASE
    WHEN price >= 50000 THEN 'High Value'
    WHEN price >= 20000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Value_Category,
SUM(price) AS Total_Price
FROM products
GROUP BY Value_Category;

-- Q19
SELECT category, AVG(price) AS Average_Price
FROM products
GROUP BY category;

-- Q20
SELECT product_name, category, price,
CASE
    WHEN price >= 50000 THEN 'High Value'
    WHEN price >= 20000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Price_Status
FROM products;

-- Q21
SELECT * FROM (
    SELECT product_name, category, price,
    CASE
        WHEN price >= 50000 THEN 'High Value'
        WHEN price >= 20000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Price_Status
    FROM products
) t
WHERE Price_Status = 'High Value';

-- Q22
SELECT
CASE
    WHEN price >= 50000 THEN 'High Value'
    WHEN price >= 20000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS Price_Category,
COUNT(*) AS Total_Products,
AVG(price) AS Average_Price,
MAX(price) AS Maximum_Price,
MIN(price) AS Minimum_Price
FROM products
GROUP BY Price_Category;

-- Q23
SELECT
CASE
    WHEN price >= 50000 THEN 'High'
    WHEN price >= 20000 THEN 'Medium'
    ELSE 'Low'
END AS Price_Level,
COUNT(*) AS Total_Products
FROM products
GROUP BY Price_Level;

-- Q24
SELECT category, AVG(price) AS Average_Price
FROM products
GROUP BY category
ORDER BY Average_Price DESC
LIMIT 1;

-- Q25
SELECT product_name, category, price, Price_Grade,
COUNT(*) OVER (
    PARTITION BY Price_Grade
) AS Total_Products
FROM (
    SELECT product_name, category, price,
    CASE
        WHEN price >= 50000 THEN 'Grade A'
        WHEN price >= 20000 THEN 'Grade B'
        ELSE 'Grade C'
    END AS Price_Grade
    FROM products
) t;