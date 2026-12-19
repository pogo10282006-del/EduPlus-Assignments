-- Assignment 10: UNION Clause

-- Q1
CREATE DATABASE IF NOT EXISTS banking_db;
USE banking_db;

CREATE TABLE savings_accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    account_holder VARCHAR(100) NOT NULL,
    city VARCHAR(60),
    balance DECIMAL(12,2),
    account_open_date DATE,
    branch VARCHAR(80),
    status VARCHAR(30)
);

CREATE TABLE current_accounts LIKE savings_accounts;

-- Q2
INSERT INTO savings_accounts
(account_holder, city, balance, account_open_date, branch, status)
VALUES
('Ramesh Gupta','Pune',85000,'2020-03-15','Pune Main','Active'),
('Sunita Rao','Mumbai',120000,'2019-07-20','Andheri','Active'),
('Anil Joshi','Delhi',45000,'2021-01-10','Connaught','Active'),
('Meena Patil','Pune',200000,'2018-05-05','Kothrud','Active'),
('Vikram Singh','Nagpur',32000,'2022-09-01','Nagpur Main','Inactive'),
('Priya Mehta','Mumbai',95000,'2020-11-15','Bandra','Active'),
('Suresh Nair','Chennai',150000,'2017-03-22','Anna Nagar','Active'),
('Kavita Desai','Pune',67000,'2021-06-30','Shivajinagar','Active'),
('Harish Tiwari','Delhi',28000,'2023-02-14','Lajpat Nagar','Inactive'),
('Lata Iyer','Chennai',180000,'2016-08-10','T Nagar','Active'),
('Rohit Sharma','Nagpur',52000,'2022-04-18','Dharampeth','Active'),
('Deepa Verma','Mumbai',73000,'2019-12-05','Dadar','Active');

-- Q3
INSERT INTO current_accounts
(account_holder, city, balance, account_open_date, branch, status)
VALUES
('Infosys Ltd','Pune',5000000,'2015-01-01','Pune Main','Active'),
('TCS Mumbai','Mumbai',8500000,'2014-06-15','BKC','Active'),
('Ramesh Gupta','Pune',250000,'2018-03-15','Pune Main','Active'),
('Delhi Traders','Delhi',1200000,'2016-09-20','Connaught','Active'),
('Sunita Rao','Mumbai',350000,'2019-07-20','Andheri','Active'),
('Nagpur Exports','Nagpur',920000,'2017-11-30','Nagpur Main','Active'),
('Chennai Tech','Chennai',2100000,'2015-05-10','Anna Nagar','Active'),
('Meena Patil','Pune',180000,'2020-01-05','Kothrud','Inactive'),
('Hyderabad Retail','Hyderabad',750000,'2018-08-22','Begumpet','Active'),
('Priya Mehta','Mumbai',95000,'2020-11-15','Bandra','Active');

-- Q4
SELECT account_holder, city FROM savings_accounts
UNION
SELECT account_holder, city FROM current_accounts;

-- Q5
SELECT account_holder, city FROM savings_accounts
UNION ALL
SELECT account_holder, city FROM current_accounts;

-- Q6
SELECT account_holder, city, 'Savings' AS Account_Type
FROM savings_accounts
UNION ALL
SELECT account_holder, city, 'Current'
FROM current_accounts;

-- Q7
SELECT account_holder FROM savings_accounts
WHERE status = 'Active'
UNION
SELECT account_holder FROM current_accounts
WHERE status = 'Active';

-- Q8
SELECT city FROM savings_accounts
UNION
SELECT city FROM current_accounts;

-- Q9
SELECT account_holder, city, balance, 'Savings' AS Account_Type
FROM savings_accounts WHERE city = 'Pune'
UNION ALL
SELECT account_holder, city, balance, 'Current'
FROM current_accounts WHERE city = 'Pune';

-- Q10
SELECT account_holder, balance, 'Savings' AS Account_Type
FROM savings_accounts WHERE balance > 100000
UNION ALL
SELECT account_holder, balance, 'Current'
FROM current_accounts WHERE balance > 1000000;

-- Q11
SELECT account_holder, city, status, 'Savings' AS Account_Type
FROM savings_accounts WHERE status = 'Inactive'
UNION ALL
SELECT account_holder, city, status, 'Current'
FROM current_accounts WHERE status = 'Inactive';

-- Q12
SELECT account_holder, balance, 'Savings' AS Account_Type
FROM savings_accounts
UNION ALL
SELECT account_holder, balance, 'Current'
FROM current_accounts
ORDER BY balance DESC;

-- Q13
SELECT account_holder, balance, 'Savings' AS Account_Type
FROM savings_accounts
UNION ALL
SELECT account_holder, balance, 'Current'
FROM current_accounts
ORDER BY balance DESC
LIMIT 5;

-- Q14
SELECT account_holder FROM (
    SELECT DISTINCT account_holder, 'Savings' AS Account_Type
    FROM savings_accounts
    UNION ALL
    SELECT DISTINCT account_holder, 'Current'
    FROM current_accounts
) t
GROUP BY account_holder
HAVING COUNT(DISTINCT Account_Type) = 2;

-- Q15
SELECT account_holder, city FROM (
    SELECT account_holder, city, 'Savings' AS Account_Type
    FROM savings_accounts
    UNION ALL
    SELECT account_holder, city, 'Current'
    FROM current_accounts
) t
GROUP BY account_holder, city
HAVING SUM(Account_Type = 'Savings') > 0
AND SUM(Account_Type = 'Current') = 0;

-- Q16
SELECT account_holder, account_open_date, 'Savings' AS Account_Type
FROM savings_accounts WHERE account_open_date < '2020-01-01'
UNION ALL
SELECT account_holder, account_open_date, 'Current'
FROM current_accounts WHERE account_open_date < '2018-01-01';

-- Q17
SELECT 'Savings' AS Account_Type, COUNT(*) AS Total_Accounts
FROM savings_accounts
UNION ALL
SELECT 'Current', COUNT(*) FROM current_accounts;

-- Q18
SELECT 'Savings' AS Account_Type, SUM(balance) AS Total_Balance
FROM savings_accounts
UNION ALL
SELECT 'Current', SUM(balance) FROM current_accounts;

-- Q19
ALTER TABLE savings_accounts
ADD account_category VARCHAR(30);

ALTER TABLE current_accounts
ADD account_category VARCHAR(30);

UPDATE savings_accounts
SET account_category = 'Personal'
WHERE account_id > 0;

UPDATE current_accounts
SET account_category = 'Business'
WHERE account_id > 0;

SELECT account_holder, balance, account_category
FROM savings_accounts
UNION ALL
SELECT account_holder, balance, account_category
FROM current_accounts;

-- Q20
SELECT branch, COUNT(*) AS Total_Accounts,
'Savings' AS Account_Type
FROM savings_accounts GROUP BY branch
UNION ALL
SELECT branch, COUNT(*), 'Current'
FROM current_accounts GROUP BY branch
ORDER BY branch;

-- Q21
SELECT account_holder, city FROM savings_accounts
WHERE city IN ('Mumbai', 'Chennai')
UNION
SELECT account_holder, city FROM current_accounts
WHERE city IN ('Mumbai', 'Chennai');

-- Q22
SELECT account_holder, account_open_date,
'Savings' AS Account_Type
FROM savings_accounts
UNION ALL
SELECT account_holder, account_open_date, 'Current'
FROM current_accounts
ORDER BY account_open_date ASC;

-- Q23
SELECT account_holder, account_open_date, balance,
'Savings' AS Account_Type
FROM savings_accounts WHERE YEAR(account_open_date) = 2020
UNION ALL
SELECT account_holder, account_open_date, balance, 'Current'
FROM current_accounts WHERE YEAR(account_open_date) = 2020;

-- Q24
SELECT city, COUNT(*) AS Total_Accounts,
'Savings' AS Account_Type
FROM savings_accounts GROUP BY city
UNION ALL
SELECT city, COUNT(*), 'Current'
FROM current_accounts GROUP BY city
ORDER BY city, Account_Type DESC;

-- Q25
SELECT account_holder, balance, 'Savings' AS Account_Type
FROM savings_accounts
UNION ALL
SELECT account_holder, balance, 'Current'
FROM current_accounts
ORDER BY balance DESC
LIMIT 1;

-- Q26
SELECT * FROM (
    SELECT account_holder, balance, 'Savings' AS Account_Type
    FROM savings_accounts
    UNION ALL
    SELECT account_holder, balance, 'Current'
    FROM current_accounts
) t
WHERE balance BETWEEN 50000 AND 500000
ORDER BY balance ASC;

-- Q27
SELECT branch FROM savings_accounts
UNION
SELECT branch FROM current_accounts;

-- Q28
SELECT account_holder, 'Savings Only' AS Account_Type
FROM savings_accounts
UNION
SELECT account_holder, 'Current Only'
FROM current_accounts
ORDER BY account_holder;

-- Q29
SELECT account_holder, city, balance, branch, status,
'Savings' AS Account_Type
FROM savings_accounts WHERE status = 'Active'
UNION ALL
SELECT account_holder, city, balance, branch, status, 'Current'
FROM current_accounts WHERE status = 'Active'
ORDER BY city ASC, balance DESC;

-- Q30
(SELECT account_holder, balance, 'Savings' AS Account_Type
FROM savings_accounts
ORDER BY balance DESC LIMIT 3)
UNION ALL
(SELECT account_holder, balance, 'Current'
FROM current_accounts
ORDER BY balance DESC LIMIT 3)
ORDER BY balance DESC;