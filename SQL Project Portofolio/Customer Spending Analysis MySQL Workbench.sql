-- NUMBER OF CUSTOMERS PER COUNTRY --

SELECT Country, COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY Country
ORDER BY NumberOfCustomers DESC;

-- TOP 5 MOST EXPENSIVE PRODUCTS --

SELECT ProductName, Price
FROM Products
ORDER BY Price DESC
LIMIT 5;

-- ORDERS HANDLED PER EMPLOYEE --

SELECT e.FirstName, e.LastName, COUNT(o.OrderID) AS OrdersHandled
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID
ORDER BY OrdersHandled DESC;

-- TOTAL SPENDING BY CUSTOMER -- 

SELECT c.CustomerName, 
       SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID
ORDER BY TotalSpent DESC
LIMIT 10;

-- PRODUCTS COUNT PER CATEGORY --

SELECT cat.CategoryName, COUNT(p.ProductID) AS ProductCount
FROM Categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryID;


# Most customers are from Germany, showing a strong regional presence. 
# The most expensive product is 'Côte de Blaye', '263.5', indicating premium product sales potential. 
# Employee 'Margaret Peacock', handled the most orders (40), showing top-performing staff.
# Customer 'Ernst Handel', spent the most (35631.21), valuable for targeted marketing.
# Category 'Confections', has the highest number of products (13), indicating product line focus.
