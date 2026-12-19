-- Assignment 14: ORDER BY Clause

-- Q1
CREATE DATABASE IF NOT EXISTS orderby_assignment;

-- Q2
USE orderby_assignment;

-- Q3
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    purchase_date DATE
);

-- Q4
INSERT INTO products
(product_name, category, price, quantity, purchase_date)
VALUES
('Laptop','Electronics',55000,3,'2026-01-10'),
('Mobile','Electronics',25000,5,'2026-02-15'),
('Chair','Furniture',3000,10,'2025-03-20'),
('Table','Furniture',8000,4,'2026-04-12'),
('Shirt','Clothing',1500,20,'2026-05-18'),
('Jeans','Clothing',2000,15,'2025-06-25'),
('Keyboard','Electronics',1200,8,'2026-07-10'),
('Washing Machine','Electronics',35000,2,'2026-08-15'),
('Sofa','Furniture',40000,3,'2026-09-20'),
('Headphones','Electronics',2500,12,'2026-10-12');

-- Q5
SELECT * FROM products;

-- Q6
SELECT * FROM products ORDER BY price ASC;

-- Q7
SELECT * FROM products ORDER BY price DESC;

-- Q8
SELECT * FROM products ORDER BY product_name ASC;

-- Q9
SELECT * FROM products ORDER BY product_name DESC;

-- Q10
SELECT * FROM products ORDER BY quantity ASC;

-- Q11
SELECT * FROM products ORDER BY quantity DESC;

-- Q12
SELECT * FROM products
ORDER BY category, price;

-- Q13
SELECT * FROM products
ORDER BY category DESC, quantity ASC;

-- Q14
SELECT product_name, price * quantity AS Total_Amount
FROM products ORDER BY Total_Amount;

-- Q15
SELECT product_name, price * quantity AS Total_Amount
FROM products ORDER BY Total_Amount ASC;

-- Q16
SELECT UPPER(product_name) AS Product_Name
FROM products ORDER BY Product_Name ASC;

-- Q17
SELECT LOWER(product_name) AS Product_Name
FROM products ORDER BY Product_Name ASC;

-- Q18
SELECT product_name,
CHAR_LENGTH(product_name) AS Name_Length
FROM products ORDER BY Name_Length;

-- Q19
SELECT * FROM products
ORDER BY CHAR_LENGTH(product_name) DESC;

-- Q20
SELECT * FROM products
ORDER BY CHAR_LENGTH(product_name) ASC;

-- Q21
SELECT * FROM products
ORDER BY purchase_date ASC;

-- Q22
SELECT * FROM products
ORDER BY purchase_date DESC;

-- Q23
SELECT * FROM products
ORDER BY purchase_date, product_name;

-- Q24
SELECT product_name,
MONTH(purchase_date) AS Purchase_Month
FROM products ORDER BY Purchase_Month;

-- Q25
SELECT product_name,
YEAR(purchase_date) AS Purchase_Year
FROM products ORDER BY Purchase_Year;

-- Q26
SELECT product_name,
YEAR(purchase_date) AS Purchase_Year,
MONTH(purchase_date) AS Purchase_Month
FROM products
ORDER BY Purchase_Year, Purchase_Month;

-- Q27
SELECT product_name,
DATEDIFF(CURDATE(), purchase_date) AS Total_Days
FROM products ORDER BY Total_Days;

-- Q28
SELECT product_name,
DATE_FORMAT(purchase_date, '%d-%m-%Y') AS Formatted_Date
FROM products ORDER BY purchase_date;

-- Q29
SELECT product_name,
DATE_FORMAT(purchase_date, '%M %Y') AS Month_Year
FROM products
ORDER BY YEAR(purchase_date), MONTH(purchase_date);

-- Q30
SELECT category, COUNT(*) AS Total_Products
FROM products GROUP BY category;

-- Q31
SELECT category, SUM(quantity) AS Total_Quantity
FROM products GROUP BY category;

-- Q32
SELECT category, SUM(price * quantity) AS Total_Revenue
FROM products GROUP BY category;

-- Q33
SELECT category, AVG(price) AS Average_Price
FROM products GROUP BY category;

-- Q34
SELECT category, MAX(price) AS Highest_Price
FROM products GROUP BY category;

-- Q35
SELECT category, MIN(price) AS Lowest_Price
FROM products GROUP BY category;

-- Q36
SELECT category, SUM(price * quantity) AS Total_Revenue
FROM products GROUP BY category
ORDER BY Total_Revenue;

-- Q37
SELECT category, SUM(quantity) AS Total_Quantity
FROM products GROUP BY category
ORDER BY Total_Quantity;

-- Q38
SELECT product_name,
price * quantity AS Total_Amount,
price * quantity * 0.18 AS GST_Amount
FROM products;

-- Q39
SELECT product_name,
price * quantity AS Total_Amount,
price * quantity * 0.18 AS GST_Amount,
CASE
    WHEN price >= 50000 THEN 'Premium'
    WHEN price >= 20000 THEN 'Mid Range'
    ELSE 'Budget'
END AS Price_Category
FROM products;

-- Q40
SELECT *, price * quantity AS Total_Amount
FROM products ORDER BY Total_Amount DESC;

-- Q41
SELECT *, price * quantity * 0.18 AS GST_Amount
FROM products ORDER BY GST_Amount ASC;

-- Q42
SELECT product_id,
UPPER(product_name) AS Product_Name,
category, price, quantity, purchase_date
FROM products ORDER BY Product_Name;

-- Q43
SELECT * FROM products
ORDER BY CHAR_LENGTH(product_name), price;

-- Q44
SELECT * FROM products
ORDER BY YEAR(purchase_date),
MONTH(purchase_date), purchase_date;

-- Q45
SELECT * FROM products
ORDER BY category, product_name, price;

-- Q46
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    order_date DATE
);

INSERT INTO orders
(customer_name, product_name, quantity, unit_price, order_date)
VALUES
('Ganesh','Laptop',1,55000,'2026-01-10'),
('Rahul','Mobile',2,25000,'2026-02-15'),
('Priya','Chair',4,3000,'2026-03-20'),
('Soham','Table',2,8000,'2026-04-12'),
('Ganesh','Keyboard',2,1200,'2026-05-18'),
('Neha','Shirt',5,1500,'2026-06-25'),
('Rahul','Jeans',3,2000,'2026-07-10'),
('Priya','Sofa',1,40000,'2026-08-15'),
('Ganesh','Headphones',2,2500,'2026-09-20'),
('Soham','Mobile',1,25000,'2026-10-12');

-- Q47
SELECT * FROM orders ORDER BY order_date;

-- Q48
SELECT customer_name,
quantity * unit_price AS Total_Bill
FROM orders ORDER BY Total_Bill;

-- Q49
SELECT customer_name,
SUM(quantity * unit_price) AS Total_Order_Amount
FROM orders GROUP BY customer_name
ORDER BY Total_Order_Amount DESC;

-- Q50
SELECT customer_name,
COUNT(*) AS Total_Orders
FROM orders GROUP BY customer_name
ORDER BY Total_Orders;