-- Part D : SQL Joins (31–40)

USE banking_analysis;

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