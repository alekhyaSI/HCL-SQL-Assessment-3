
-- HCL SQL Assessment 3
-- Task 5: Views, Indexes and Constraints

USE HCL_SQL_Assessment;


-- Q28: Create a view for employees earning
-- more than 50000

CREATE OR REPLACE VIEW HighSalaryEmployees AS
SELECT
    Employee_ID,
    Employee_Name,
    Salary,
    City,
    Department_ID
FROM Employee
WHERE Salary > 50000;


-- Q29: Retrieve records from the view

SELECT * FROM HighSalaryEmployees;


-- Q30: Create an index on City column

CREATE INDEX idx_employee_city
ON Employee(City);


-- Verify the index

SHOW INDEX FROM Employee;


-- Q31: Clustered and Non-Clustered Indexes
-- Theory:
-- Clustered index determines the physical row order.
-- Non-clustered index stores separate index entries
-- that point to table records.
-- MySQL InnoDB uses the primary key as its clustered index.


-- Q32: Create a table with all required constraints

CREATE TABLE Employee_Constraints (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);


-- Verify table structure

DESCRIBE Employee_Constraints;


-- Q33: ON DELETE CASCADE example

CREATE TABLE Department_Cascade (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

CREATE TABLE Employee_Cascade (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department_ID INT,
    FOREIGN KEY (Department_ID)
        REFERENCES Department_Cascade(Department_ID)
        ON DELETE CASCADE
);


-- Insert sample records

INSERT INTO Department_Cascade
VALUES (201, 'Testing');

INSERT INTO Employee_Cascade
VALUES (1, 'Ramesh', 201);


-- Delete department
-- Its associated employee record is also deleted

DELETE FROM Department_Cascade
WHERE Department_ID = 201;


-- Verify CASCADE

SELECT * FROM Employee_Cascade;


-- Q33: ON DELETE SET NULL example

CREATE TABLE Department_SetNull (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

CREATE TABLE Employee_SetNull (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Department_ID INT NULL,
    FOREIGN KEY (Department_ID)
        REFERENCES Department_SetNull(Department_ID)
        ON DELETE SET NULL
);


-- Insert sample records

INSERT INTO Department_SetNull
VALUES (301, 'Development');

INSERT INTO Employee_SetNull
VALUES (2, 'Suresh', 301);


-- Delete department

DELETE FROM Department_SetNull
WHERE Department_ID = 301;


-- Verify SET NULL

SELECT * FROM Employee_SetNull;


-- Q34: Test foreign key constraint

-- This query should produce a foreign key error
-- because Department_ID 999 does not exist.

-- Execute separately if you want to test:
-- INSERT INTO Employee
-- (Employee_ID, Employee_Name, Salary, City, Department_ID)
-- VALUES (8, 'TestUser', 30000, 'Hyderabad', 999);
