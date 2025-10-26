# Customer Spending Analysis (MySQL)

## Project Overview Analyzed customer transaction data using MySQL Workbench to calculate total spending per customer.

## Tools Used MySQL Workbench
SQL (GROUP BY, JOIN, SUM)

## Key Learnings
- Writing SQL queries to aggregate and analyze data
- Understanding customer purchasing patterns
- Using MySQL Workbench for data analysis

## Query Example
```sql
SELECT CustomerName, SUM(Amount) AS Total_Spending
FROM Orders
JOIN Customers ON Orders.CustomerID = Customers.CustomerID
GROUP BY CustomerName
ORDER BY Total_Spending DESC;
