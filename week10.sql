use company;


CREATE view  view_customer_locations AS
SELECT CustomerName,Country FROM Customers;

SELECT * FROM view_customer_locations;

CREATE view view_product_sales AS 

SELECT P.ProductName,
	SUM(OD.Quantity) AS TotalQuantity
FROM OrderDetails OD
JOIN Products P ON OD.ProductID = P.ProductID
GROUP BY P.ProductName;


SELECT * FROM view_product_sales
WHERE TotalQuantity = 150; 


#3) Countries With the Most Customers.

CREATE view view_customer_country_count AS
SELECT
	Country,
	COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

SELECT * FROM view_customer_country_count;



#4) Orders with Shipper Information.


CREATE view view_order_shipper AS

SELECT 
	O.OrderID,
	O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O 
join Customers C ON O.CustomerId =C.CustomerId
join Shippers S ON O.ShipperId = S.ShipperId;



SELECT ShipperName,COUNT(*) AS OrderCount
FROM view_order_shipper
GROUP BY ShipperName
ORDER BY OrderCount DESC;
