
# Banking Data Analysis Using SQL

## Project Overview

This project focuses on analysing banking data using MySQL to understand customer distribution, account balances, transaction behaviour and branch performance.

The project consists of 50 business questions solved using basic to advanced SQL techniques. The objective is to transform raw banking data into meaningful business insights and actionable recommendations.

## Project Objectives

- Analyse customer demographics and geographical distribution.
- Evaluate account balances across different account types.
- Analyse monthly deposit and withdrawal trends.
- Evaluate branch performance based on customer count and account balances.
- Identify high-value customers.
- Identify accounts without recorded transactions.
- Analyse month-over-month transaction growth.
- Identify unusual transaction activity.

## Tools and Technologies

- MySQL
- MySQL Workbench 8.0
- SQL
- GitHub

## Dataset Description

The project uses a synthetic banking dataset consisting of four relational tables.

| Table | Records | Description |
|---|---:|---|
| Customers | 500 | Customer information and demographics |
| Accounts | 650 | Account types, balances and account status |
| Branches | 10 | Bank branch information |
| Transactions | 4,696 | Banking transaction records |

The transaction data covers 2024 and 2025.

## Database Relationships

- Customers to Accounts: One-to-Many
- Branches to Accounts: One-to-Many
- Accounts to Transactions: One-to-Many

Primary keys and foreign keys were used to maintain relationships and data integrity across the database.

## Project Structure

```text
Banking-Analysis-SQL/
│
├── Datasets/
│   ├── customers.csv
│   ├── accounts.csv
│   ├── branches.csv
│   └── transactions.csv
│
├── SQL_Queries/
│   ├── 00_Database_Setup.sql
│   ├── 01_Basic_SQL.sql
│   ├── 02_Filtering_and_CASE.sql
│   ├── 03_Aggregate_Functions.sql
│   ├── 04_Joins.sql
│   └── 05_Advanced_SQL.sql
│
├── Screenshots/
└── README.md
```

## SQL Concepts Used

- Database creation and table design
- Primary and foreign keys
- SELECT, WHERE and ORDER BY
- DISTINCT, BETWEEN, IN and LIKE
- CASE statements
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK()
- ROW_NUMBER()
- LAG()
- PARTITION BY
- Date functions
- NULL handling
- NOT EXISTS

## Business Questions

A total of 50 business questions were solved across five sections.

| Section | SQL Concepts | Questions |
|---|---|---:|
| Part A | Basic SQL Analysis | 10 |
| Part B | Filtering and CASE Statements | 10 |
| Part C | Aggregate Functions and GROUP BY | 10 |
| Part D | SQL Joins | 10 |
| Part E | Subqueries and Advanced Analysis | 10 |
| **Total** | | **50** |

## Key Business Findings

### 1. Customer Distribution

- The bank has 500 registered customers across eight cities.
- Chandigarh has the highest customer base with 71 customers, representing 14.2% of total customers.
- Delhi has the lowest customer base with 53 customers, representing 10.6%.

### 2. Account Balance Analysis

- The total account balance across all account types is approximately ₹8.13 crore.
- Savings accounts hold the highest total balance of approximately ₹2.84 crore.
- Fixed deposit accounts hold approximately ₹2.74 crore.
- Current accounts hold approximately ₹2.54 crore.

### 3. Branch Performance

- Pune Main Branch has the highest total account balance of approximately ₹94 lakh.
- Pune Main Branch also has the highest number of associated customers, with 70 customers.
- Gurugram Main Branch has the lowest total account balance of approximately ₹70.41 lakh.

### 4. High-Value Customer Analysis

- The customer with the highest combined account balance holds approximately ₹8.39 lakh.
- Identifying high-value customers can support targeted customer retention strategies.

### 5. Account Engagement Analysis

- Several accounts classified as active have no recorded transactions.
- These accounts represent potential opportunities for customer engagement and further investigation.

### 6. Monthly Transaction Growth

- Monthly transaction amounts fluctuate throughout the observed period.
- March 2024 recorded transaction amount growth of 11.34% compared with February 2024.
- September 2024 recorded a decline of 10.01% compared with August 2024.

### 7. Unusual Transaction Analysis

- Transactions exceeding twice their respective account's average transaction amount were identified using a CTE and INNER JOIN.
- These transactions can be flagged for further review.
- Unusual transaction activity does not necessarily indicate fraud.

## Business Recommendations

- Investigate customer acquisition opportunities in cities with comparatively smaller customer bases.
- Study Pune Main Branch as a potential benchmark for other branches.
- Develop targeted retention strategies for high-value customers.
- Investigate active accounts without recorded transactions.
- Monitor monthly transaction trends to support operational planning.
- Review unusually large transactions as part of transaction monitoring.

## SQL Query Output Screenshots

### Customer Distribution

![Customer Distribution](Screenshots/Customer_Distribution.png)

### Top 10 Customers by Account Balance

![Top Customers](Screenshots/Top_10_Customers.png)

### Account Balance by Account Type

![Account Balance](Screenshots/Balance_by_Account_Type.png)

### Monthly Deposits

![Monthly Deposits](Screenshots/Monthly_Deposits.png)

### Monthly Withdrawals

![Monthly Withdrawals](Screenshots/Monthly_Withdrawals.png)

### Customers by Branch

![Customers by Branch](Screenshots/Customers_by_Branch.png)

### Branch Performance

![Branch Performance](Screenshots/Branch_Performance.png)

### Accounts Without Transactions

![Accounts Without Transactions](Screenshots/Accounts_Without_Transactions.png)

### Monthly Transaction Growth

![Monthly Transaction Growth](Screenshots/Monthly_Transaction_Growth.png)

### Unusual Transactions

![Unusual Transactions](Screenshots/Unusual_Transactions.png)

## How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Execute the 00_Database_Setup.sql file.
4. Import the four CSV datasets into their respective tables.
5. Import branches and customers before accounts, followed by transactions, to satisfy foreign key constraints.
6. Treat blank annual income values as NULL and ensure that date formats match the database schema.
7. Select the banking_analysis database.
8. Execute the SQL query files individually in numerical order.
9. Review the results and compare them with the provided screenshots.

## Analytical Assumptions and Limitations

- The dataset is synthetic and is intended for educational and portfolio purposes.
- Customer age and account balance categories use predefined analytical thresholds.
- Monthly growth analysis assumes consecutive calendar months are available.
- Total transaction amount represents recorded transaction activity, not bank revenue or net cash flow.
- Branch account balances do not represent branch profitability.
- The unusual transaction threshold is a simple analytical rule, not a validated fraud detection model.
- Some screenshots display only a portion of the complete query output.

## Conclusion

This project demonstrates the practical application of SQL in solving banking-related business problems. It covers relational database design, customer analysis, transaction monitoring, branch performance evaluation and advanced SQL techniques.

Through this project, I strengthened my understanding of SQL and developed practical skills in converting raw data into meaningful business insights.
