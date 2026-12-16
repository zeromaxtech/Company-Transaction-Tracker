SHOW DATABASES;

CREATE DATABASE Company_Transcation_Tracker;

USE Company_Transcation_Tracker;
SHOW TABLES;

CREATE TABLE teams (team_id INT AUTO_INCREMENT PRIMARY KEY, team_name VARCHAR(60) NOT NULL UNIQUE, monthly_budget DECIMAL(12,2) NOT NULL DEFAULT 0.00, 
 CHECK (monthly_budget >= 0) );


CREATE TABLE banks (bank_id INT PRIMARY KEY, bank_name VARCHAR(80) NOT NULL UNIQUE,BIC VARCHAR(12)); 

CREATE TABLE payment_apps (app_id INT PRIMARY KEY,app_name VARCHAR(50) NOT NULL UNIQUE,provider VARCHAR(80)) ;

CREATE TABLE categories (category_id INT PRIMARY KEY,category_name VARCHAR(60) NOT NULL UNIQUE,category_type VARCHAR(100) NOT NULL,
						CONSTRAINT chk_categories_type CHECK (category_type IN ('INCOME', 'EXPENSE')));


CREATE TABLE accounts (account_id INT PRIMARY KEY,bank_name VARCHAR(80),account_number VARCHAR(20) NOT NULL UNIQUE,
                        balance DECIMAL(14,2) NOT NULL DEFAULT 0.00,CONSTRAINT chk_account_balance CHECK (balance >= 0));


CREATE TABLE transactions (txn_id INT PRIMARY KEY,account_id INT NOT NULL,app_id INT NULL,bank_id INT NULL,category_id INT NOT NULL,
						   team_id INT NULL,reference_no VARCHAR(30) NOT NULL UNIQUE,direction VARCHAR(6) NOT NULL,amount DECIMAL(12,2) NOT NULL,
						   status VARCHAR(10) NOT NULL DEFAULT 'PENDING',txn_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,counterparty_name VARCHAR(100),
                           CHECK (direction IN ('CREDIT', 'DEBIT')),CHECK (amount > 0),CHECK (status IN ('SUCCESS', 'FAILED', 'PENDING', 'REVERSED')),CHECK (direction = 'CREDIT' OR team_id IS NOT NULL),
						   FOREIGN KEY (account_id) REFERENCES accounts(account_id) ON DELETE RESTRICT,
                           FOREIGN KEY (app_id) REFERENCES payment_apps(app_id) ON DELETE RESTRICT,
                           FOREIGN KEY (bank_id) REFERENCES banks(bank_id) ON DELETE RESTRICT,
						   FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT,
                           FOREIGN KEY (team_id) REFERENCES teams(team_id) ON DELETE RESTRICT);


