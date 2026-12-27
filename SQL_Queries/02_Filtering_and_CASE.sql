-- Part B : Filtering and CASE Statements (11–20)

USE banking_analysis;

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
