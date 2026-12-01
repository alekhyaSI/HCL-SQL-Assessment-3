
-- HCL SQL Assessment 3
-- Task 6: Transactions and ACID Properties

USE HCL_SQL_Assessment;


-- Q35: Create Account table

CREATE TABLE IF NOT EXISTS Account (
    Account_ID INT PRIMARY KEY,
    Account_Name VARCHAR(50) NOT NULL,
    Balance DECIMAL(10,2) NOT NULL
);


-- Insert sample account records

INSERT INTO Account (Account_ID, Account_Name, Balance)
VALUES
(1, 'Account A', 10000.00),
(2, 'Account B', 5000.00);


-- Verify initial balances

SELECT * FROM Account;


-- Transfer 5000 from Account A to Account B

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000
WHERE Account_ID = 1
AND Balance >= 5000;

UPDATE Account
SET Balance = Balance + 5000
WHERE Account_ID = 2;

-- Verify updated balances before committing

SELECT * FROM Account;

COMMIT;


-- Verify committed balances

SELECT * FROM Account;


-- Q36: ROLLBACK example

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 1000
WHERE Account_ID = 1;

-- Check temporary balance

SELECT * FROM Account;

-- Undo the update

ROLLBACK;


-- Verify original committed balances are restored

SELECT * FROM Account;


-- Q37: ACID Properties
-- Atomicity: All transaction operations succeed or none.
-- Consistency: Database remains valid before and after transaction.
-- Isolation: Concurrent transactions do not interfere improperly.
-- Durability: Committed changes remain permanently saved.


-- Q38: Dirty Read
-- A dirty read happens when one transaction reads
-- uncommitted data modified by another transaction.
-- READ COMMITTED isolation prevents dirty reads.


-- Q39: Isolation Level Comparison
-- READ COMMITTED:
-- Reads only committed data.
-- Non-repeatable reads may occur.
--
-- SERIALIZABLE:
-- Strongest standard isolation level.
-- Transactions behave as if executed sequentially.


-- Q40: Restore database to previous state
-- ROLLBACK cancels uncommitted changes.

