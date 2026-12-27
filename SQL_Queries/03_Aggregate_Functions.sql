-- Part C : Aggregate Functions and GROUP BY (21–30)

USE banking_analysis;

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