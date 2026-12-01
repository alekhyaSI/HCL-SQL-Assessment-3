
-- HCL SQL Assessment 3
-- Task 4: Joins and Aggregations

USE HCL_SQL_Assessment;


-- Q18: INNER JOIN
-- Display employee names with department names

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_Name
FROM Employee e
INNER JOIN Department d
ON e.Department_ID = d.Department_ID;


-- Q19: LEFT JOIN
-- Display all employees, including employees without a department

SELECT
    e.Employee_ID,
    e.Employee_Name,
    e.Department_ID,
    d.Department_Name
FROM Employee e
LEFT JOIN Department d
ON e.Department_ID = d.Department_ID;


-- Q20: RIGHT JOIN
-- Display all departments, including departments without employees

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Department_ID = d.Department_ID;


-- Q21: FULL OUTER JOIN
-- MySQL does not directly support FULL OUTER JOIN.
-- Use LEFT JOIN and RIGHT JOIN with UNION.

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
LEFT JOIN Department d
ON e.Department_ID = d.Department_ID

UNION

SELECT
    e.Employee_ID,
    e.Employee_Name,
    d.Department_ID,
    d.Department_Name
FROM Employee e
RIGHT JOIN Department d
ON e.Department_ID = d.Department_ID;


-- Q22: Count employees in each department

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q23: Average salary for each department

SELECT
    d.Department_Name,
    AVG(e.Salary) AS Average_Salary
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q24: Departments having more than one employee

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Employee_Count
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name
HAVING COUNT(e.Employee_ID) > 1;


-- Q25: Find maximum and minimum salary

SELECT
    MAX(Salary) AS Maximum_Salary,
    MIN(Salary) AS Minimum_Salary
FROM Employee;


-- Q26: Total salary expenditure by department

SELECT
    d.Department_Name,
    COALESCE(SUM(e.Salary), 0) AS Total_Salary
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;


-- Q27: Department names and count of employees
-- earning more than 50000

SELECT
    d.Department_Name,
    COUNT(
        CASE
            WHEN e.Salary > 50000 THEN 1
        END
    ) AS High_Salary_Employee_Count
FROM Department d
LEFT JOIN Employee e
ON d.Department_ID = e.Department_ID
GROUP BY d.Department_ID, d.Department_Name;
