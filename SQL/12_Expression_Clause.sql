-- Assignment 12: Expression Clause

-- Q1
CREATE DATABASE IF NOT EXISTS sales_management;
USE sales_management;

-- Q2
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    purchase_date DATE
);

-- Q3
INSERT INTO products
(product_name, quantity, unit_price, discount, purchase_date)
VALUES
('Laptop',2,55000,5000,CURDATE()),
('Mobile',3,20000,2000,'2026-10-15'),
('Keyboard',5,1500,500,'2026-08-20'),
('Monitor',2,18000,1500,'2026-05-10'),
('Mouse',10,800,400,'2026-11-15'),
('Printer',2,15000,1000,'2025-10-20'),
('Tablet',3,25000,3000,'2026-12-01'),
('Headphones',4,3000,800,'2026-01-15');

-- Q4
SELECT * FROM products;

-- Q5
SELECT product_name,
quantity * unit_price AS Total_Amount
FROM products;

-- Q6
SELECT product_name, unit_price, discount,
(quantity * unit_price) - discount AS Final_Amount
FROM products;

-- Q7
SELECT quantity, unit_price,
quantity * unit_price AS Total_Purchase_Value
FROM products;

-- Q8
SELECT * FROM products
WHERE quantity * unit_price > 30000;

-- Q9
SELECT * FROM products
WHERE quantity * unit_price > 10000;

-- Q10
SELECT product_name,
(quantity * unit_price) - discount AS Payable_Amount
FROM products;

-- Q11
SELECT * FROM products
WHERE purchase_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 30 DAY) AND CURDATE();

-- Q12
SELECT * FROM products
WHERE purchase_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 1 YEAR) AND CURDATE();

-- Q13
SELECT * FROM products
WHERE purchase_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 6 MONTH) AND CURDATE();

-- Q14
SELECT UPPER(product_name) AS Product_Name,
unit_price FROM products;

-- Q15
SELECT product_name,
ROUND(((quantity * unit_price) - discount) / 12, 2)
AS Monthly_Payment
FROM products;

-- Q16
SELECT product_name,
ROUND(((quantity * unit_price) - discount) / 4, 2)
AS Quarterly_Payment
FROM products;

-- Q17
SELECT product_name, unit_price,
unit_price > 20000 AS Price_Condition
FROM products;

-- Q18
SELECT product_name,
quantity * unit_price AS Total_Amount,
(quantity * unit_price) - discount AS Final_Amount
FROM products;

-- Q19
SELECT * FROM products
WHERE (quantity * unit_price) - discount > 25000;

-- Q20
SELECT product_name AS Product,
quantity AS Total_Quantity,
quantity * unit_price AS Purchase_Value
FROM products;

-- Q21
SELECT product_name,
unit_price * 0.18 AS Tax_Amount
FROM products;

-- Q22
SELECT product_name,
unit_price * 1.18 AS Amount_With_Tax
FROM products;

-- Q23
SELECT product_name, quantity,
(quantity * unit_price) / quantity AS Average_Cost
FROM products;

-- Q24
SELECT * FROM products
WHERE quantity * unit_price < 15000;

-- Q25
SELECT product_name, purchase_date,
purchase_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 30 DAY) AND CURDATE()
AS Recent_Purchase
FROM products;

-- Q26
SELECT UPPER(product_name) AS Product_Name,
(quantity * unit_price) - discount AS Discounted_Amount
FROM products;

-- Q27
SELECT product_name,
(quantity * unit_price) -
((quantity * unit_price) - discount) AS Difference_Amount
FROM products;

-- Q28
SELECT product_name, quantity, unit_price,
quantity * unit_price AS Total_Purchase_Value,
(quantity * unit_price) - discount AS Final_Payable
FROM products;

-- Q29
SELECT product_name,
unit_price >= 30000 AS High_Price_Category
FROM products;

-- Q30
CREATE TABLE inventory (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    purchase_date DATE
);

INSERT INTO inventory
(item_name, quantity, unit_price, discount, purchase_date)
VALUES
('Chair',5,3000,500,'2026-10-10'),
('Table',3,8000,1000,'2026-11-15'),
('Laptop',2,60000,5000,'2026-12-01'),
('Fan',4,2500,300,'2026-08-20'),
('Printer',2,15000,1500,'2026-05-12'),
('Monitor',3,18000,2000,CURDATE());

-- Q30(a)
SELECT * FROM inventory;

-- Q30(b)
SELECT item_name,
quantity * unit_price AS Total_Value
FROM inventory;

-- Q30(c)
SELECT item_name,
(quantity * unit_price) - discount AS Payable_Amount
FROM inventory;

-- Q30(d)
SELECT * FROM inventory
WHERE quantity * unit_price > 20000;

-- Q30(e)
SELECT * FROM inventory
WHERE purchase_date BETWEEN
DATE_SUB(CURDATE(), INTERVAL 6 MONTH) AND CURDATE();

-- Q30(f)
SELECT UPPER(item_name) AS Item_Name
FROM inventory;

-- Q30(g)
SELECT item_name,
ROUND(((quantity * unit_price) - discount) / 12, 2)
AS Monthly_Installment
FROM inventory;

-- Q30(h)
SELECT item_name,
unit_price > 10000 AS Price_Condition
FROM inventory;