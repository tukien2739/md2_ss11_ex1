CREATE DATABASE BankDB;
USE BankDB;

CREATE TABLE accounts (
    accountID INT PRIMARY KEY AUTO_INCREMENT,
    balance   DECIMAL(10, 2) NOT NULL DEFAULT 0
);

CREATE TABLE transactions (
    transactionID   INT PRIMARY KEY AUTO_INCREMENT,
    fromAccountID   INT,
    toAccountID     INT,
    amount          DECIMAL(10, 2),
    transactionDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO accounts (balance) VALUES
(1000000), (300000), (5000000), (2000000), (0),
(750000), (1500000), (200000), (3000000), (450000);

SELECT * FROM accounts WHERE accountID = 1;  

START TRANSACTION;
UPDATE accounts SET balance = balance + 1000000 WHERE accountID = 1;
COMMIT;

SELECT * FROM accounts WHERE accountID = 1;