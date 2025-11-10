create database TechSolutions;
use TechSolutions;
CREATE TABLE Employees (EmployeeID INT PRIMARY KEY AUTO_INCREMENT,FirstName VARCHAR(50),LastName VARCHAR(50),Salary DECIMAL(10, 2),BirthDate DATE,HireDate DATE);
insert into Employees (FirstName, LastName, Salary, BirthDate, HireDate)VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
CREATE TABLE Orders (OrderID INT PRIMARY KEY AUTO_INCREMENT,OrderDate DATE,TotalAmount DECIMAL(10, 2),EmployeeID INT,FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID));
INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-1', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
SELECT EmployeeId, FirstName, ROUND(Salary) AS rounded_salary
FROM employees;
SELECT EmployeeId, FirstName, ABS(Salary) AS absolute_salary
FROM employees;
SELECT OrderID, CEIL(TotalAmount) AS ceiling_amount
FROM orders;
SELECT COUNT(*) AS Total_Employees
FROM Employees;
SELECT SUM(Salary) AS Total_Salary_Expense
FROM Employees;
SELECT AVG(TotalAmount) AS Average_Order_Amount
FROM Orders;
SELECT MAX(Salary) AS Highest_Salary,
       MIN(Salary) AS Lowest_Salary
FROM Employees;
SELECT UPPER(FirstName) AS UpperCase_Name,
       LOWER(FirstName) AS LowerCase_Name
FROM Employees;
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;
SELECT SUBSTRING(ProductName, 1, 3) AS ShortName
FROM Products;
