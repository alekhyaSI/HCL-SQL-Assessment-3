-- HCL SQL Assessment 3
-- Task 1: Database Design

CREATE DATABASE HCL_SQL_Assessment;

USE HCL_SQL_Assessment;

-- Create Department table

CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50) NOT NULL UNIQUE
);

-- Create Employee table

CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Salary DECIMAL(10,2) NOT NULL,
    City VARCHAR(50),
    Department_ID INT,

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
);