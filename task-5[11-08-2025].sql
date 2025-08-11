-- task-5
  -- Create the Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50)
);

-- Insert data into the Customers table
INSERT INTO Customers (CustomerID, CustomerName) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

-- Create the Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE
);

-- Insert data into the Orders table
INSERT INTO Orders (OrderID, CustomerID, OrderDate) VALUES
(101, 1, '2025-01-15'),
(102, 2, '2025-01-16'),
(103, 1, '2025-01-17'),
(104, 5, '2025-01-18'); -- Note: CustomerID 5 does not exist in the Customers table

-- ---------------------------------------------------------
-- inner join
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate
FROM
    Customers AS C
INNER JOIN
    Orders AS O
ON
    C.CustomerID = O.CustomerID;

-- ----------------------------------------------------------
-- left join
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate
FROM
    Customers AS C
LEFT JOIN
    Orders AS O
ON
    C.CustomerID = O.CustomerID;
-- ----------------------------------------------------
-- right join 

-- Standard SQL query for RIGHT JOIN
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate
FROM
    Customers AS C
RIGHT JOIN
    Orders AS O
ON
    C.CustomerID = O.CustomerID;
-- --------------------------------------------------
-- full outer join
-- Standard SQL query for FULL OUTER JOIN
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderDate
FROM
    Customers AS C
FULL OUTER JOIN
    Orders AS O
ON
    C.CustomerID = O.CustomerID;