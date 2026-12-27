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