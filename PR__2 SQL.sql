CREATE DATABASE IF NOT EXISTS DataTransformer;
USE DataTransformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10, 2)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Alice', 'Johnson', '  alice@email.com  ', '2023-01-10'); -- Extra row with spaces for TRIM query

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-01', 1200.00), -- Extra row for discount/running total
(104, 3, '2023-08-05', 600.00);  -- Extra row for discount

INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Bob', 'Williams', 'IT', '2022-05-15', 75000.00); -- Extra row for salary categories

SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
SELECT o.OrderID, o.TotalAmount, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching.
-- Note: MySQL does not have a direct FULL OUTER JOIN. We simulate it using UNION.
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 5. Subquery to find customers who have placed orders worth more than the average amount.
SELECT CustomerID, FirstName, LastName 
FROM Customers 
WHERE CustomerID IN (
    SELECT CustomerID FROM Orders 
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

-- 6. Subquery to find employees with salaries above the average salary.
SELECT EmployeeID, FirstName, LastName, Salary 
FROM Employees 
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

SELECT OrderID, OrderDate, 
       YEAR(OrderDate) AS OrderYear, 
       MONTH(OrderDate) AS OrderMonth 
FROM Orders;

SELECT OrderID, OrderDate, 
       DATEDIFF(CURDATE(), OrderDate) AS DaysSinceOrder 
FROM Orders;

SELECT OrderID, OrderDate, 
       DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate 
FROM Orders;

SELECT CustomerID, CONCAT(FirstName, ' ', LastName) AS FullName 
FROM Customers;

SELECT CustomerID, FirstName, 
       REPLACE(FirstName, 'John', 'Jonathan') AS ReplacedName 
FROM Customers;

SELECT CustomerID, 
       UPPER(FirstName) AS UpperFirstName, 
       LOWER(LastName) AS LowerLastName 
FROM Customers;

SELECT CustomerID, Email AS OriginalEmail, 
       TRIM(Email) AS TrimmedEmail 
FROM Customers;

SELECT OrderID, OrderDate, TotalAmount, 
       SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal 
FROM Orders;

SELECT OrderID, TotalAmount, 
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank 
FROM Orders;

SELECT OrderID, TotalAmount, 
       CASE 
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500 THEN '5% off'
           ELSE 'No discount'
       END AS DiscountApplied
FROM Orders;

SELECT EmployeeID, FirstName, Salary, 
       CASE 
           WHEN Salary >= 70000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;