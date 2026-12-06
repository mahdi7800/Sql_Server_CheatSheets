/*
===========================================================
 File Name : demo_ntile_orders_partition.sql
 Purpose   : Demonstrate the NTILE() window function
             with Common Table Expressions (CTE).
 Database  : Northwind
 Author    : Mahdi Davoudi
 Date      : 2026/12/06
===========================================================

 Description:
 This script demonstrates how to use the NTILE() window
 function to divide order records into five approximately
 equal groups based on OrderID.

 The first group is then extracted and stored in a new
 table named FirstOrderGroup.

 Technical Concepts:
 - Common Table Expressions (CTE)
 - Window Functions
 - NTILE()
 - SELECT INTO
 - WHERE Filtering
*/


USE Northwind;
GO 

WITH T
AS 
(
SELECT * ,NTILE(5)OVER(ORDER BY O.OrderID) AS OrderGroup
FROM Orders AS O
)
SELECT *
INTO FirstOrderGroup 
FROM T 
WHERE OrderGroup = 1
