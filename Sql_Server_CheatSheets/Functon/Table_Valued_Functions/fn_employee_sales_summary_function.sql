/*
===========================================================
 File Name : fn_employee_sales_summary_function.sql
 Purpose   : Demonstrate Inline Table-Valued Functions
             with aggregate functions and derived tables.
 Database  : Northwind
 Author    : Mahdi Davoudi
 Date      : 2026/12/05
===========================================================

 Description:
 This script demonstrates how to create and execute an
 Inline Table-Valued Function to retrieve sales performance
 summaries for a specific employee.

 The function returns employee information, total orders,
 distinct products sold, total quantities, total sales,
 and average order value.

 Parameters:
 @EmployeeID : Employee identifier (INT).

 Returned Columns:
 EmployeeID        : Unique employee identifier.
 FullName          : Employee's full name.
 TotalOrders       : Total number of distinct orders handled.
 TotalProducts     : Number of distinct products sold.
 TotalQuantity     : Total quantity of products sold.
 TotalSales        : Total sales amount after applying discounts.
 AverageOrderValue : Average monetary value of the employee's orders.

 Filtering Logic:
 Only employees with total sales greater than 5000 are returned.

 Technical Concepts:
 - Inline Table-Valued Functions (iTVF)
 - INNER JOIN
 - GROUP BY
 - HAVING
 - Aggregate Functions (SUM, COUNT, AVG)
 - COUNT(DISTINCT)
 - Derived Tables
 - Correlated Subqueries
 - Parameterized Filtering
*/

USE Northwind;
GO 


CREATE OR ALTER FUNCTION dbo.fn_EmployeeSalesSummary (@EmployeeID int)
RETURNS TABLE 
AS 
RETURN
	SELECT E.EmployeeID , CONVERT(nvarchar(80),CONCAT(E.FirstName,N' ',E.LastName)) AS FullName , 
	   COUNT(DISTINCT O.OrderID) AS TotalOrders ,
	   COUNT(DISTINCT P.ProductID) AS TotalProducts,
	   SUM(OD.Quantity) AS TotalQuantity,
	   CONVERT(money,SUM(OD.UnitPrice * OD.Quantity *(1-OD.Discount))) AS TotalSales ,
	   (SELECT AVG (TotalSales) 
	    FROM (SELECT O1.OrderID, CONVERT(money,SUM(OD1.UnitPrice * OD1.Quantity *(1-OD1.Discount))) AS TotalSales 
			  FROM [Order Details] AS OD1 INNER JOIN Orders AS O1 ON OD1.OrderID = O1.OrderID
			  WHERE O1.EmployeeID = E.EmployeeID
			  GROUP BY O1.OrderID
			 ) AS S
		) AS AverageOrderValue
	FROM Employees AS E INNER JOIN Orders AS O ON E.EmployeeID = O.EmployeeID
					INNER JOIN [Order Details] AS OD ON O.OrderID = OD.OrderID
					INNER JOIN Products AS P ON P.ProductID = OD.ProductID
	WHERE E.EmployeeID = @EmployeeID
	GROUP BY E.EmployeeID , CONVERT(nvarchar(80),CONCAT(E.FirstName,N' ',E.LastName))
	HAVING CONVERT(money,SUM(OD.UnitPrice * OD.Quantity *(1-OD.Discount))) > 5000 
GO


 -- Execute the function for employee with ID 1
SELECT *
FROM dbo.fn_EmployeeSalesSummary(1);
GO