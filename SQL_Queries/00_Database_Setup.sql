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