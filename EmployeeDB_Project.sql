CREATE DATABASE EmployeeDB;
USE EmployeeDB;
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);
INSERT INTO Departments VALUES
(1,'HR'),
(2,'IT'),
(3,'Finance'),
(4,'Marketing');
SELECT * FROM Departments;
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    DepartmentID INT,
    Salary INT,
    City VARCHAR(50),
    JoinDate DATE,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);
INSERT INTO Employees VALUES
(101,'Amit',1,45000,'Delhi','2022-01-10'),
(102,'Priya',2,65000,'Mumbai','2021-03-15'),
(103,'Rahul',3,55000,'Pune','2020-05-12'),
(104,'Sneha',4,50000,'Delhi','2023-07-01'),
(105,'Rohan',2,70000,'Bangalore','2019-09-10'),
(106,'Neha',1,48000,'Jaipur','2021-08-20'),
(107,'Arjun',3,60000,'Chennai','2018-11-25'),
(108,'Pooja',4,52000,'Delhi','2022-12-30'),
(109,'Karan',2,75000,'Hyderabad','2017-02-18'),
(110,'Simran',1,47000,'Lucknow','2023-04-08');
SELECT * FROM Employees;
SHOW TABLES;
DESC Departments;
DESC Employees;
SELECT Name, Salary
FROM Employees;
SELECT *
FROM Employees
WHERE Salary > 50000;
SELECT *
FROM Employees
WHERE City = 'Delhi';
SELECT *
FROM Employees
WHERE DepartmentID = 2;
SELECT *
FROM Employees
WHERE JoinDate > '2021-12-31';
SELECT *
FROM Employees
ORDER BY Salary DESC;
SELECT *
FROM Employees
ORDER BY Salary ASC;
SELECT
DepartmentID,
COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentID;
SELECT
d.DepartmentName,
COUNT(*) AS TotalEmployees
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
d.DepartmentName,
AVG(e.Salary) AS AverageSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
d.DepartmentName,
SUM(e.Salary) AS TotalSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
select * 
from Employees
where Salary > 60000;
select *
from Employees
where city = 'Mumbai';
select *
from Employees
order by salary DESC 
limit 3;
SELECT
City,
COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY City;
SELECT
d.DepartmentName,
MAX(e.Salary) AS HighestSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
    d.DepartmentName,
    AVG(e.Salary) AS AverageSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
HAVING AVG(e.Salary) > 50000;
SELECT
    d.DepartmentName,
    COUNT(*) AS TotalEmployees
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
HAVING COUNT(*) > 2;
SELECT
    e.EmployeeID,
    e.Name,
    d.DepartmentName,
    e.Salary,
    e.City
FROM Employees e
INNER JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
SELECT
    e.Name,
    d.DepartmentName
FROM Employees e
LEFT JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
SELECT
    e.Name,
    d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
SELECT *
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);
SELECT *
FROM Employees
WHERE Salary =
(
    SELECT MAX(Salary)
    FROM Employees
);
CREATE VIEW EmployeeDetails AS
SELECT
    e.EmployeeID,
    e.Name,
    d.DepartmentName,
    e.Salary,
    e.City,
    e.JoinDate
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID;
SELECT * FROM EmployeeDetails;
SELECT Name, Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 3;
SELECT
    d.DepartmentName,
    ROUND(AVG(e.Salary),2) AS AverageSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
    City,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY City
ORDER BY TotalEmployees DESC;
SELECT *
FROM Employees
WHERE JoinDate > '2021-12-31';
SELECT
    d.DepartmentName,
    MAX(e.Salary) AS HighestSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
    d.DepartmentName,
    MIN(e.Salary) AS LowestSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
SELECT *
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);
SHOW TABLES;
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT
d.DepartmentName,
COUNT(*) AS TotalEmployees
FROM Employees e
JOIN Departments d
ON e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName;
SELECT
e.Name,
d.DepartmentName,
e.Salary
FROM Employees e
JOIN Departments d
ON e.DepartmentID=d.DepartmentID;
SELECT
d.DepartmentName,
AVG(e.Salary) AS AverageSalary
FROM Employees e
JOIN Departments d
ON e.DepartmentID=d.DepartmentID
GROUP BY d.DepartmentName
HAVING AVG(e.Salary)>50000;
SELECT *
FROM Employees
WHERE Salary>(
SELECT AVG(Salary)
FROM Employees
);
SELECT * FROM EmployeeDetails;
