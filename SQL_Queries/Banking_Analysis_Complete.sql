CREATE DATABASE IF NOT EXISTS banking_analysis;
USE banking_analysis;

CREATE TABLE IF NOT EXISTS branches (
  branch_id INT PRIMARY KEY,
  branch_name VARCHAR(100) NOT NULL,
  city VARCHAR(60) NOT NULL,
  ifsc_code VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(120) NOT NULL,
  city VARCHAR(60) NOT NULL,
  gender VARCHAR(20),
  date_of_birth DATE,
  join_date DATE,
  annual_income DECIMAL(12,2) NULL
);

CREATE TABLE IF NOT EXISTS accounts (
  account_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  branch_id INT NOT NULL,
  account_type VARCHAR(30) NOT NULL,
  balance DECIMAL(14,2) NOT NULL,
  account_status VARCHAR(20) NOT NULL,
  open_date DATE,
  CONSTRAINT fk_accounts_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  CONSTRAINT fk_accounts_branch FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE IF NOT EXISTS transactions (
  transaction_id INT PRIMARY KEY,
  account_id INT NOT NULL,
  transaction_date DATE NOT NULL,
  transaction_type VARCHAR(30) NOT NULL,
  amount DECIMAL(14,2) NOT NULL,
  description VARCHAR(150),
  CONSTRAINT fk_transactions_account FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- Part A : Basic SQL Analysis (1–10)

-- 1. Display all customer records.
SELECT * FROM customers;

-- 2. Find the total number of customers registered with the bank.
SELECT COUNT(*) AS total_customers 
FROM customers;

-- 3. Display customers from a particular city (e.g. Delhi).
SELECT * FROM customers
WHERE city = 'Delhi';

-- 4. Find the number of customers in each city.
SELECT city, COUNT(*) AS total_customers
FROM customers 
GROUP BY city
ORDER BY total_customers DESC;

-- 5. Display all active bank accounts.
SELECT * FROM accounts
WHERE account_status = 'Active';

-- 6. Count the total number of accounts in the database.
SELECT COUNT(*) AS total_accounts 
FROM accounts;

-- 7. Calculate the average account balance.
SELECT ROUND(AVG(balance),2) AS average_balance
FROM accounts;

-- 8. Find the highest and lowest account balances.
SELECT MAX(balance) AS highest_balance,
MIN(balance) AS lowest_balance
FROM accounts;

-- 9. Display the 10 customers with the highest account balances.
SELECT c.customer_id, c.customer_name, ROUND(SUM(a.balance),2) AS total_balance
FROM customers c
INNER JOIN accounts a
ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_balance DESC
LIMIT 10;

-- 10. Count the total number of transactions recorded by the bank.
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- Part B : Filtering and CASE Statements (11–20)

-- 11. Find customers whose annual income exceeds 8,00,000, if the dataset includes annual income.
SELECT * FROM customers
WHERE annual_income > 800000;

-- 12. Display accounts with balances between 10,000 and 1,00,000.
SELECT * FROM accounts
WHERE balance BETWEEN 10000 AND 100000;

-- 13. Find all savings and current accounts.
SELECT * FROM accounts
WHERE account_type IN ('Savings','Current');

-- 14. Identify customers living in selected cities (e.g. Delhi, Mumbai, Chandigarh).
SELECT * FROM customers
WHERE city IN ('Delhi','Mumbai','Chandigarh');

-- 15. Find customers whose names begin with the letter 'A'.
SELECT * FROM customers
WHERE customer_name LIKE 'A%';

-- 16. Classify customers into age groups: Young, Adult, and Senior.
SELECT customer_id, customer_name, date_of_birth,
TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age, 
CASE
	WHEN date_of_birth IS NULL THEN 'Unknown'
	WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 30 THEN 'Young'
    WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 60 THEN 'Adult'
    ELSE 'Senior'
    END AS age_group 
FROM customers;

-- 17. Categorise account balances into Low, Medium, and High.
SELECT account_id, account_type, balance,
CASE
	WHEN balance < 10000 THEN 'Low'
    WHEN balance <= 100000 THEN 'Medium'
    ELSE 'High'
    END AS balance_category 
FROM accounts;

-- 18. Classify transactions according to their transaction type.
SELECT transaction_id, account_id, transaction_type, amount,
CASE
	WHEN transaction_type = 'Deposit' THEN 'Cash Inflow'
    WHEN transaction_type = 'Withdrawal' THEN 'Cash Outflow'
    ELSE 'Other Transaction'
    END AS transaction_category
FROM transactions;

-- 19. Identify accounts that are inactive or closed.
SELECT * FROM accounts
WHERE account_status IN ('Inactive', 'Closed');

-- 20. Find transactions with amounts greater than a specified threshold (e.g. 50000).
SELECT * FROM transactions
WHERE amount > 50000
ORDER BY amount DESC;

-- Part C : Aggregate Functions and GROUP BY (21–30)

-- 21. Calculate the total account balance for each account type.
SELECT account_type, ROUND(SUM(balance),2) AS total_balance 
FROM accounts
GROUP BY account_type;

-- 22. Find the average balance for each account type.
SELECT account_type, ROUND(AVG(balance),2) AS average_balance 
FROM accounts
GROUP BY account_type;

-- 23. Count the number of accounts belonging to each customer.
SELECT c.customer_id, c.customer_name,
       COUNT(a.account_id) AS total_accounts
FROM customers AS c
LEFT JOIN accounts AS a
ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_accounts DESC;

-- 24. Calculate the total deposit amount for each month.
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
ROUND(SUM(amount),2) AS total_deposits
FROM transactions 
WHERE transaction_type = 'Deposit'
GROUP BY month
ORDER BY month;

-- 25. Calculate the total withdrawal amount for each month.
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month,
ROUND(SUM(amount),2) AS total_withdrawals
FROM transactions 
WHERE transaction_type = 'Withdrawal'
GROUP BY month
ORDER BY month;

-- 26. Find the number of transactions for each transaction type.
SELECT transaction_type, COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

-- 27. Identify customers who have more than one bank account.
SELECT customer_id, COUNT(account_id) AS total_accounts 
FROM accounts
GROUP BY customer_id
HAVING COUNT(account_id) > 1
ORDER BY total_accounts DESC;

-- 28. Find account types whose average balance exceeds 50,000.
SELECT account_type, ROUND(AVG(balance),2) as average_balance
FROM accounts 
GROUP BY account_type
HAVING AVG(balance) > 50000;

-- 29. Calculate the total number of customers associated with each branch.
SELECT b.branch_id, b.branch_name, 
COUNT(DISTINCT a.customer_id) AS total_customers
FROM branches AS b
LEFT JOIN accounts AS a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_customers DESC;

-- 30. Identify the five branches with the highest number of accounts.
SELECT b.branch_id, b.branch_name, 
COUNT(a.account_id) AS total_accounts
FROM branches AS b
LEFT JOIN accounts AS a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_accounts DESC
LIMIT 5;

-- Part D : SQL Joins (31–40)

-- 31. Display each customer's name alongside their account details.
SELECT c.customer_name, a.*
FROM customers AS c
INNER JOIN accounts AS a 
ON c.customer_id = a.customer_id;

-- 32. Display customer names with their account types and balances.
SELECT c.customer_name, a.account_type, a.balance
FROM customers AS c
INNER JOIN accounts AS a 
ON c.customer_id = a.customer_id;

-- 33. Find all transactions along with their associated account IDs.
SELECT t.*, a.account_id AS associated_account_id
FROM transactions AS t
INNER JOIN accounts AS a
ON t.account_id = a.account_id;

-- 34. Display customer names and their transaction histories.
SELECT c.customer_id, c.customer_name, t.transaction_id, 
	   t.transaction_date, t.transaction_type, t.amount
FROM customers AS c
INNER JOIN accounts AS a
ON c.customer_id = a.customer_id
INNER JOIN transactions AS t
ON a.account_id = t.account_id 
ORDER BY c.customer_id, t.transaction_date;

-- 35. Find the total transaction amount for each customer.
SELECT c.customer_id, c.customer_name, 
ROUND(SUM(t.amount), 2) AS total_transaction_amount 
FROM customers AS c
INNER JOIN accounts AS a
ON c.customer_id = a.customer_id
INNER JOIN transactions AS t
ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transaction_amount DESC;

-- 36. Display branch names alongside the accounts associated with each branch.
SELECT b.branch_name, a.*
FROM branches AS b
INNER JOIN accounts AS a
ON b.branch_id = a.branch_id;

-- 37. Calculate the total account balance associated with each branch.
SELECT b.branch_id,b.branch_name, ROUND(SUM(a.balance),2) AS total_balance
FROM branches AS b
INNER JOIN accounts AS a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_balance DESC;

-- 38. Find customers who do not have a bank account, if such records exist.
SELECT c.customer_id, c.customer_name 
FROM customers AS c
LEFT JOIN accounts AS a
ON c.customer_id = a.customer_id
WHERE a.account_id IS NULL;

-- 39. Find accounts that have no recorded transactions.
SELECT a.* FROM accounts AS a
LEFT JOIN transactions AS t
ON a.account_id = t.account_id 
WHERE t.transaction_id IS NULL;

-- 40. Display customer, account, and transaction details using multiple joins.
SELECT c.customer_id, c.customer_name, c.city,
	   a.account_id, a.account_type, a.balance, a.account_status,
       t.transaction_id, t.transaction_date, t.transaction_type, t.amount
FROM customers AS c
INNER JOIN accounts AS a
ON c.customer_id = a.customer_id
INNER JOIN transactions AS t
ON a.account_id = t.account_id;

-- Part E : Subqueries and Advanced Analysis (41–50)

USE banking_analysis;

-- 41. Find customers whose account balance is greater than the overall average account balance.
SELECT c.customer_id, c.customer_name, 
	   a.account_id, a.balance
FROM customers AS c
INNER JOIN accounts AS a
ON c.customer_id = a.customer_id
WHERE a.balance > ( SELECT AVG(balance) FROM accounts);

-- 42. Identify customers who have the highest account balance in their respective cities.
WITH city_balance AS (
	SELECT c.customer_id, c.customer_name, c.city,
		   a.account_id, a.balance,
           DENSE_RANK() OVER (PARTITION BY c.city
           ORDER BY a.balance DESC) AS balance_rank
           FROM customers AS c
           INNER JOIN accounts AS a
           ON c.customer_id = a.customer_id
)
SELECT * FROM city_balance
WHERE balance_rank = 1;

-- 43. Find customers whose total transaction amount exceeds the average customer transaction amount.
WITH customer_transactions AS(
	SELECT c.customer_id, c.customer_name, SUM(t.amount) AS total_transaction_amount 
    FROM customers AS c
    INNER JOIN accounts AS a 
    ON c.customer_id = a.customer_id 
    INNER JOIN transactions AS t 
    ON a.account_id = t.account_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT * FROM customer_transactions
WHERE total_transaction_amount > (
SELECT AVG(total_transaction_amount)
FROM customer_transactions )
ORDER BY total_transaction_amount DESC;

-- 44. Rank customers according to their total transaction amounts.
SELECT c.customer_id, c.customer_name, SUM(t.amount) AS total_transaction_amount ,
	DENSE_RANK() OVER(ORDER BY SUM(t.amount) DESC) AS customer_rank
    FROM customers AS c
    INNER JOIN accounts AS a 
    ON c.customer_id = a.customer_id 
    INNER JOIN transactions AS t 
    ON a.account_id = t.account_id
    GROUP BY c.customer_id, c.customer_name
    ORDER BY customer_rank;
    
-- 45. Find the top three customers by transaction amount.
SELECT c.customer_id, c.customer_name, SUM(t.amount) AS total_transaction_amount 
FROM customers AS c
INNER JOIN accounts AS a
ON c.customer_id = a.customer_id
INNER JOIN transactions AS t
ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transaction_amount DESC, c.customer_id
LIMIT 3;

-- 46. Calculate monthly transaction totals and compare them with the previous month.
WITH monthly_transactions AS (
    SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS month, SUM(amount) AS total_amount
    FROM transactions
    GROUP BY month
),
monthly_comparison AS (
    SELECT month, total_amount,
           LAG(total_amount) OVER (ORDER BY month) AS previous_month_amount
    FROM monthly_transactions
)
SELECT month,
       ROUND(total_amount,2) AS total_amount, 
       ROUND(previous_month_amount, 2) AS previous_month_amount,
       ROUND(total_amount - previous_month_amount,2)  AS monthly_change,
       ROUND((total_amount - previous_month_amount)/ NULLIF(previous_month_amount, 0) * 100,2) AS growth_percentage
FROM monthly_comparison
ORDER BY month;

-- 47. Identify accounts with unusually high transaction amounts compared with their own average transaction amount.
WITH account_average AS (
    SELECT account_id, AVG(amount) AS average_amount
    FROM transactions
    GROUP BY account_id
)
SELECT t.transaction_id, t.account_id, t.transaction_date, t.transaction_type, t.amount,
       ROUND(a.average_amount, 2) AS average_amount
FROM transactions AS t
INNER JOIN account_average AS a
ON t.account_id = a.account_id
WHERE t.amount > 2 * a.average_amount
ORDER BY t.amount DESC;

-- 48. Rank branches by the total balances of their associated accounts.

SELECT b.branch_id, b.branch_name,
       COALESCE(SUM(a.balance), 0) AS total_balance,
       DENSE_RANK() OVER (ORDER BY COALESCE(SUM(a.balance), 0) DESC) AS branch_rank
FROM branches AS b
LEFT JOIN accounts AS a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY branch_rank;


-- 49. Find each customer's first recorded transaction.
WITH ranked_transactions AS (
    SELECT c.customer_id, c.customer_name,
           t.transaction_id, t.transaction_date, t.transaction_type, t.amount,
           ROW_NUMBER() OVER (PARTITION BY c.customer_id
               ORDER BY t.transaction_date, t.transaction_id
           ) AS transaction_rank
    FROM customers AS c
    INNER JOIN accounts AS a
    ON c.customer_id = a.customer_id
    INNER JOIN transactions AS t
    ON a.account_id = t.account_id
)
SELECT * FROM ranked_transactions
WHERE transaction_rank = 1;

-- 50. Identify customers who have not made any transactions during a specified period (e.g. 2025).
SELECT c.customer_id, c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM accounts AS a
    INNER JOIN transactions AS t
    ON a.account_id = t.account_id
    WHERE a.customer_id = c.customer_id AND
	t.transaction_date >= '2025-01-01' AND t.transaction_date < '2026-01-01'
);