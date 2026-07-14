CREATE TABLE Product (
  ProductID INT,
  ProductName VARCHAR(50)
);
-- Customer Dimension
CREATE TABLE Customer (
  CustomerID INT,
  CustomerName VARCHAR(50)
);
-- Time Dimension
CREATE TABLE Time (
  TimeID INT,
  Month VARCHAR(20)
);
-- Fact Table
CREATE TABLE Sales (
  SaleID INT,
  ProductID INT,
  CustomerID INT,
  TimeID INT,
  Quantity INT,
  Amount DECIMAL(10,2)
);
-- Sample Data
INSERT INTO Product VALUES
(1, 'Laptop'),
(2, 'Mouse'),
(3, 'Printer');

INSERT INTO Customer VALUES
(101, 'Alice'),
(102, 'Bob'),
(103, 'Eve');

INSERT INTO Time VALUES
(1001, 'January'),
(1002, 'February'),
(1003, 'March');

INSERT INTO Sales VALUES
(1, 1, 101, 1001, 2, 2000.00),
(2, 2, 102, 1002, 5, 150.00),
(3, 3, 103, 1003, 1, 300.00),
(4, 1, 102, 1002, 1, 1000.00),
(5, 2, 101, 1001, 3, 90.00),
(6, 3, 102, 1003, 2, 600.00);

-- Star Schema Output Query
SELECT S.SaleID, P.ProductName, C.CustomerName, T.Month,
       S.Quantity, S.Amount
FROM Sales S
JOIN Product P ON S.ProductID = P.ProductID
JOIN Customer C ON S.CustomerID = C.CustomerID
JOIN Time T ON S.TimeID = T.TimeID;
