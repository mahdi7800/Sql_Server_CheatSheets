/*
===========================================================
 File Name : demo_aggregation_and_groupby_reports.sql
 Purpose   : Demonstrate Inline Table-Valued Functions
             and customer order profit reporting.
 Database  : Northwind
 Author    : Mahdi Davoudi
 Date      : 2026/12/05
===========================================================

 Description:
 This script demonstrates how to create and execute an
 Inline Table-Valued Function to retrieve customer orders,
 product details, and calculated product profit.
*/

CREATE OR ALTER FUNCTION dbo.fn_CutomerOrdersProfit (@CutomerID char(5) )
RETURNS TABLE 
AS 
RETURN 
        
           SELECT O.OrderID , O.OrderDate , P.ProductID , OD.Quantity , OD.UnitPrice , OD.Discount , 
                  dbo.fn_ProductProfit(O.OrderID ,P.ProductID) AS Profit
           FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID
                            INNER JOIN [Order Details] AS OD ON O.OrderID = OD.OrderID
                            INNER JOIN Products AS P ON OD.ProductID = P.ProductID
           WHERE O.CustomerID = @CutomerID    
      
GO 

SELECT *
FROM dbo.fn_CutomerOrdersProfit('ALFKI')
GO 