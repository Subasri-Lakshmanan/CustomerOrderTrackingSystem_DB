create database CustomerOrderTracking;

USE CustomerOrderTracking;

CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    IsActive BIT
);

INSERT INTO Customers VALUES
(1, 'Anbu', 'anbu@gmail.com', 1),
(2, 'Babu', 'babu@gmail.com', 1),
(3, 'Chitra', 'chitra@gmail.com', 0),
(4, 'David', 'david@gmail.com', 1),
(5, 'Priya', 'priya@gmail.com', 0);

SELECT * FROM Customers;

CREATE TABLE Orders
(
    OrderId INT PRIMARY KEY,
    CustomerId INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),

    FOREIGN KEY (CustomerId)
    REFERENCES Customers(CustomerId)
);

INSERT INTO Orders VALUES
(101, 1, '2026-12-01', 1500.00),
(102, 1, '2026-12-02', 2500.00),
(103, 2, '2026-12-03', 1000.00),
(104, 3, '2026-12-04', 3000.00),
(105, 4, '2026-12-05', 500.00);

SELECT * FROM Orders;

SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    Orders.OrderId,
    Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerId = Orders.CustomerId
WHERE Customers.IsActive = 1;

SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    Orders.OrderId,
    Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId
WHERE Orders.OrderId IS NULL;

SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    ISNULL(SUM(Orders.Amount), 0) AS TotalSpending
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId
GROUP BY
    Customers.CustomerId,
    Customers.CustomerName;