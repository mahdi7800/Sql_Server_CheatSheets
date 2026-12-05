/*
===========================================================
 File Name : fn_customer_orders_by_country_function.sql
 Purpose   : Demonstrate Inline Table-Valued Functions
             with optional filtering parameters.
 Database  : Northwind
 Author    : Mahdi Davoudi
 Date      : 2026/12/05
===========================================================

 Description:
 This script demonstrates how to create and execute an
 Inline Table-Valued Function to retrieve customer orders
 with an optional country filter.

 The function returns customer information, order details,
 shipping dates, freight costs, and destination countries.

 Parameters:
 @CustomerID : Customer identifier (CHAR(5)).
 @Country    : Optional shipping country filter.
               Defaults to an empty string.

 Filtering Logic:
 If @Country is empty, all orders belonging to the
 specified customer are returned.

 If @Country contains a value, only orders matching
 the specified customer and shipping country are returned.
*/

USE Northwind;
GO


CREATE OR ALTER FUNCTION dbo.fn_CustomerORcountry (@CustomerID char(5),@Country nvarchar(20) = '')
RETURNS TABLE 
AS
RETURN
		SELECT C.CustomerID , C.CompanyName , O.OrderID , O.OrderDate , O.ShippedDate , O.Freight , O.ShipCountry
		FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID
		WHERE C.CustomerID = @CustomerID AND  (LEN(@Country) = 0 OR O.ShipCountry = @Country)
GO 


-- Example 1: Retrieve all orders for customer ALFKI.
SELECT *
FROM dbo.fn_CustomerORcountry('ALFKI');

-- Example 2: Retrieve orders shipped to Mexico for customer ANATR.
SELECT *
FROM dbo.fn_CustomerORcountry('ANATR', N'Mexico');