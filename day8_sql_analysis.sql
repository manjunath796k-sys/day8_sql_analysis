-- Day 8 SQL Assignment

-- Create database
CREATE DATABASE CompanyDB;

USE CompanyDB;

-- Create departments table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    Budget DECIMAL(12,2)
);

-- Create employees table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    Experience INT,
    City VARCHAR(50),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Add department data
INSERT INTO Departments VALUES
(1,'HR',500000),
(2,'IT',1200000),
(3,'Finance',900000),
(4,'Marketing',700000),
(5,'Sales',1000000);

-- Add employee data
INSERT INTO Employees VALUES
(101,'Amit',2,75000,5,'Bangalore'),
(102,'Sneha',1,45000,2,'Mumbai'),
(103,'Rahul',5,68000,4,'Pune'),
(104,'Priya',3,82000,6,'Chennai'),
(105,'Karan',2,95000,8,'Hyderabad'),
(106,'Anjali',4,56000,3,'Delhi'),
(107,'Rohit',5,72000,5,'Mumbai'),
(108,'Neha',1,50000,3,'Bangalore'),
(109,'Arjun',3,88000,7,'Pune'),
(110,'Meera',4,61000,4,'Hyderabad');

-- ----------------------------
-- Main Task
-- ----------------------------

-- Query 1 - Show all employees
SELECT *
FROM Employees;

-- Query 2 - Employees earning more than 70000
SELECT EmployeeName, Salary
FROM Employees
WHERE Salary > 70000;

-- Query 3 - Top 5 highest paid employees
SELECT EmployeeName, Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 5;

-- Query 4 - Average salary by department
SELECT
d.DepartmentName,
AVG(e.Salary) AS AvgSalary
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;

-- Query 5 - Departments with average salary above 70000
SELECT
d.DepartmentName,
AVG(e.Salary) AS AvgSalary
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
HAVING AVG(e.Salary) > 70000;

-- Query 6 - Employee with department name
SELECT
e.EmployeeName,
d.DepartmentName,
e.Salary
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

-- Query 7 - Salary category using CASE
SELECT
EmployeeName,
Salary,
CASE
WHEN Salary >= 80000 THEN 'High Salary'
WHEN Salary >= 60000 THEN 'Medium Salary'
ELSE 'Low Salary'
END AS SalaryCategory
FROM Employees;

-- Query 8 - Employees earning above average salary
SELECT
EmployeeName,
Salary
FROM Employees
WHERE Salary >
(
SELECT AVG(Salary)
FROM Employees
);

-- Query 9 - Number of employees in each department
SELECT
d.DepartmentName,
COUNT(e.EmployeeID) AS TotalEmployees
FROM Departments d
LEFT JOIN Employees e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName;

-- Query 10 - Department with highest salary expense
SELECT
d.DepartmentName,
SUM(e.Salary) AS TotalSalary
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY TotalSalary DESC
LIMIT 1;

-- ----------------------------
-- Supporting Exercises
-- ----------------------------

-- Exercise 1 - WHERE
SELECT
EmployeeName,
City
FROM Employees
WHERE City = 'Mumbai';

-- Exercise 2 - ORDER BY and LIMIT
SELECT
EmployeeName,
Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 5;

-- Exercise 3 - COUNT, SUM and AVG
SELECT
DepartmentID,
COUNT(*) AS EmployeeCount,
SUM(Salary) AS TotalSalary,
AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentID;

-- Exercise 4 - JOIN
SELECT
e.EmployeeName,
d.DepartmentName
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;

-- Exercise 5 - HAVING
SELECT
DepartmentID,
AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentID
HAVING AVG(Salary) > 70000;

-- Exercise 6 - Subquery
SELECT
EmployeeName,
Salary
FROM Employees
WHERE Salary >
(
SELECT AVG(Salary)
FROM Employees
);

-- Extra - LEFT JOIN
SELECT
d.DepartmentName,
e.EmployeeName
FROM Departments d
LEFT JOIN Employees e
ON d.DepartmentID = e.DepartmentID;

-- Extra - RIGHT JOIN
SELECT
d.DepartmentName,
e.EmployeeName
FROM Departments d
RIGHT JOIN Employees e
ON d.DepartmentID = e.DepartmentID;

-- Summary

/*
1. IT department has the highest average salary.
2. Finance and IT have higher salary expenses.
3. Employees with salary above 80000 are in the High Salary category.
4. Some employees earn more than the company average.
5. JOIN helps combine employee and department details.
*/