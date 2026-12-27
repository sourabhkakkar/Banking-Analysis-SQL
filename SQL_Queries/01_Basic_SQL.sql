-- Part A : Basic SQL Analysis (1–10)

USE banking_analysis;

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

