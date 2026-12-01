
-- HCL SQL Assessment 3
-- Task 2: Insert Sample Data

USE HCL_SQL_Assessment;

-- Insert Department Records
INSERT INTO Department (Department_ID, Department_Name)
VALUES
(101, 'CSE'),
(102, 'ECE'),
(103, 'EEE'),
(104, 'IT');

-- Insert Employee Records
INSERT INTO Employee
(Employee_ID, Employee_Name, Salary, City, Department_ID)
VALUES
(1, 'Ravi', 45000, 'Vijayawada', 101),
(2, 'Priya', 55000, 'Hyderabad', 102),
(3, 'Kiran', 60000, 'Guntur', 101),
(4, 'Sita', 40000, 'Vijayawada', 103),
(5, 'Arjun', 35000, 'Chennai', NULL),
(6, 'Meena', 65000, 'Hyderabad', 104);

SELECT * FROM Department;

SELECT * FROM Employee;