use company;
DELIMITER $$
CREATE PROCEDURE SelectCustomerByCountry(IN c varchar(45))
begin
	SELECT * FROM Customers
    WHERE Country = c;
END $$
DELIMITER ;

SET @country = "France";
SELECT @country;
CALL SelectCustomerByCountry(@country);
SELECT @country;


DELIMITER $$
CREATE procedure GetOrderCountByShipper(in shipper varchar(45),OUT count INT)
begin
	SELECT COUNT(OrderID) INTO count
    FROM Orders
    JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID
    where ShipperName = shipper;
END $$
DELIMITER ;

select ShipperName from Shippers;
SET @order_cnt = 0;
SELECT @order_cnt;
CALL GetOrderCountByShipper("United Package",@order_cnt);
SELECT @order_cnt;



DELIMITER $$
CREATE procedure GetCustomerSalesOut(
	IN inCustomerId int,
    OUT outName varchar(255),
    out outSales float)
begin
	SELECT CustomerName into outName
    FROM Customers
    WHERE CustomerID = inCustomerId;
    
    SELECT IFNULL(SUM(p.Price * od.Quantity),0) INTO outSales
    FROM Orders o
    JOIN OrderDetails od on o.OrderID = od.OrderID
    JOIN Products p on p.ProductID = od.ProductID
    WHERE o.CustomerID = inCustomerId;
end $$
DELIMITER ;


CALL GetCustomerSalesOut(5,@name,@sales) ; SELECT @name,@sales;
CALL GetCustomerSalesOut(1,@name,@sales) ; SELECT @name,@sales;
CALL GetCustomerSalesOut(2,@name,@sales) ; SELECT @name,@sales;