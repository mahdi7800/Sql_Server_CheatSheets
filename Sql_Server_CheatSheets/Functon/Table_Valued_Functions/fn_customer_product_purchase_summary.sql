/*
===========================================================
 File Name : fn_customer_product_purchase_summary.sql
 Purpose   : Demonstrate Inline Table-Valued Functions
             with correlated subqueries and aggregate functions.
 Database  : Northwind
 Author    : Mahdi Davoudi
 Date      : 2026/12/05
===========================================================

 Description:
 This script demonstrates how to create and execute an
 Inline Table-Valued Function to retrieve product purchase
 summaries for a specific customer.

 The function returns customer information, product details,
 total purchased quantities, total sales, and the number
 of distinct orders containing each product.

 Parameters:
 @CustomerID : Customer identifier (CHAR(5)).

 Returned Columns:
 CustomerID     : Unique customer identifier.
 CompanyName    : Customer company name.
 ProductID      : Unique product identifier.
 ProductName    : Product name.
 TotalQuantity  : Total quantity of the product purchased
                  by the specified customer.
 TotalSales     : Total sales amount after applying discounts.
 TotalOrders    : Number of distinct orders containing
                  the specified product for that customer.

 Filtering Logic:
 Only products with a total purchased quantity greater
 than 10 are returned.

 Technical Concepts:
 - Inline Table-Valued Functions (iTVF)
 - INNER JOIN
 - GROUP BY
 - HAVING
 - Aggregate Functions (SUM and COUNT)
 - COUNT(DISTINCT)
 - Correlated Subqueries
 - Parameterized Filtering
*/

USE Northwind;
GO 

CREATE OR ALTER FUNCTION dbo.fn_CustomerProductPurchaseSummary (@CustomerID char(5))
RETURNS TABLE
AS 
RETURN 
	SELECT C.CustomerID , C.CompanyName , P.ProductID , P.ProductName,
		   SUM(OD.Quantity) AS TotalQuantity,
		   CONVERT(money,SUM(OD.UnitPrice * OD.Quantity *(1-OD.Discount))) AS TotalSales ,
		   (SELECT COUNT(DISTINCT O1.OrderID) 
			FROM Orders AS O1 INNER JOIN [Order Details] AS OD1 ON O1.OrderID = OD1.OrderID 
							  INNER JOIN Products AS P1 ON OD1.ProductID = P1.ProductID
			WHERE P1.ProductID = P.ProductID AND O1.CustomerID = C.CustomerID
		   ) AS TotalOrders 
	FROM Customers AS C INNER JOIN Orders AS O ON C.CustomerID = O.CustomerID
						INNER JOIN [Order Details] AS OD ON O.OrderID = OD.OrderID
						INNER JOIN Products AS P  ON P.ProductID = OD.ProductID
	WHERE C.CustomerID = @CustomerID
	GROUP BY C.CustomerID , C.CompanyName , P.ProductID , P.ProductName
	HAVING SUM(OD.Quantity) > 10 
GO 


-- Execute the function for customer ALFKI
-- Sort the results by ProductID
SELECT *
FROM dbo.fn_CustomerProductPurchaseSummary(N'ALFKI')
ORDER BY ProductID;