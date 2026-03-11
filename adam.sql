CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderTotal DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, Name, City) VALUES
(1, 'Ali Khan', 'Karachi'),
(2, 'Sara Ahmed', 'Lahore'),
(3, 'Usman Tariq', 'Karachi');

INSERT INTO Orders (OrderID, CustomerID, OrderTotal) VALUES
(101, 1, 15000),
(102, 1, 10000),
(103, 2, 5000),
(104, 3, 120000),
(105, 3, 10000);

SELECT
    c.Name,
    SUM(o.OrderTotal) AS total_lifetime_spend,
    CASE
        WHEN SUM(o.OrderTotal) > 100000 THEN 'vip'
        ELSE 'regular'
    END AS Customer_Status
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE c.City = 'Karachi'
GROUP BY c.Name
HAVING SUM(o.OrderTotal) > 20000
ORDER BY total_lifetime_spend DESC;