-- ======================================================================
-- Lab Experiment 04 – Implementation of Different Types of Operators in SQL
-- ======================================================================

-- Step 1: Create Database
DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
USE OperatorLab;

-- Step 2: Create Tables
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

-- Step 3: Insert Sample Data
INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);

SELECT EmployeeID, Name, Salary, Salary + (Salary * 0.10) AS SalaryWithBonus
FROM Employees;

SELECT EmployeeID, Name, Salary, Salary - (Salary * 0.15) AS SalaryAfterTax
FROM Employees;

SELECT EmployeeID, Name, Salary, Salary * 12 AS YearlySalary
FROM Employees;

SELECT EmployeeID, Name, Age, Age % 5 AS AgeRemainder
FROM Employees;

SELECT * FROM Employees
WHERE Age > 30 AND Salary > 50000;

SELECT * FROM Employees
WHERE Department = 'HR' OR Salary > 70000;

SELECT * FROM Employees
WHERE Address NOT LIKE '%New York%';

SELECT * FROM Employees
WHERE Salary = 60000;

SELECT * FROM Employees
WHERE Department <> 'IT';

SELECT * FROM Employees
WHERE Age < 25 AND Salary > 50000;

SELECT * FROM Employees
WHERE Age BETWEEN 25 AND 35;

SELECT * FROM Employees
WHERE Department IN ('HR', 'IT', 'Finance');

SELECT * FROM Employees
WHERE Name LIKE 'A%';

SELECT * FROM Employees
WHERE Address IS NULL;

CREATE TABLE Employees2022 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

CREATE TABLE Employees2023 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
INSERT INTO Employees2022 VALUES
(1, 'John', 'HR', 50000),
(2, 'Maya', 'IT', 60000);

INSERT INTO Employees2023 VALUES
(1, 'John', 'HR', 55000),
(3, 'Ravi', 'Finance', 65000);

SELECT EmployeeID, Name, Department 
FROM Employees 
WHERE Department = 'HR';


SELECT EmployeeID, Name, Department FROM Employees2022 WHERE Department = 'HR'
UNION
SELECT EmployeeID, Name, Department FROM Employees2023 WHERE Department = 'HR';

SELECT e22.EmployeeID, e22.Name, e22.Department
FROM Employees2022 e22
INNER JOIN Employees2023 e23 ON e22.EmployeeID = e23.EmployeeID
WHERE e22.Department = 'IT' AND e23.Department = 'IT';

SELECT e23.EmployeeID, e23.Name, e23.Department
FROM Employees2023 e23
LEFT JOIN Employees2022 e22 ON e23.EmployeeID = e22.EmployeeID
WHERE e22.EmployeeID IS NULL;