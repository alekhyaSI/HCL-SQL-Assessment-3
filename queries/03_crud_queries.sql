
-- HCL SQL Assessment 3
-- Task 3: CRUD Operations and Filtering

USE HCL_SQL_Assessment;

-- Q8: Employee table creation
-- Already completed in 01_create_tables.sql

-- Q9: Insert a new employee
INSERT INTO Employee
(Employee_ID, Employee_Name, Salary, City, Department_ID)
VALUES
(7, 'Anil', 48000, 'Hyderabad', 101);

-- Q10: Update Ravi's salary to 50000
UPDATE Employee
SET Salary = 50000
WHERE Employee_ID = 1;

-- Q11: Delete employee whose Employee_ID is 7
DELETE FROM Employee
WHERE Employee_ID = 7;

-- Q12: Select employees earning more than 45000
SELECT *
FROM Employee
WHERE Salary > 45000;

-- Q13: Select employees from Hyderabad or Vijayawada
SELECT *
FROM Employee
WHERE City IN ('Hyderabad', 'Vijayawada');

-- Q14: Select employees whose salary is between 40000 and 60000
SELECT *
FROM Employee
WHERE Salary BETWEEN 40000 AND 60000;

-- Q15: Select employees whose names start with P
SELECT *
FROM Employee
WHERE Employee_Name LIKE 'P%';

-- Q16: Select employees whose names contain letter 'a'
SELECT *
FROM Employee
WHERE Employee_Name LIKE '%a%';

-- Q17: Display employees whose Department_ID is NULL
SELECT *
FROM Employee
WHERE Department_ID IS NULL;
