-- UPDATE Orders
-- SET Original_Price =
--     CASE Order_ID
--         WHEN 1001 THEN 999
--         WHEN 1002 THEN 700
--         WHEN 1003 THEN 699
--         WHEN 1004 THEN 1999
--         WHEN 1005 THEN 2999
--         WHEN 1006 THEN 399
--         WHEN 1007 THEN 220
--         WHEN 1008 THEN 1499
--         WHEN 1009 THEN 17999
--         WHEN 1010 THEN 2299
--     END;

SELECT * FROM ORDERS;
-- Round Unit_Price to 2 decimal places.
SELECT Unit_Price, ROUND(Unit_Price,2 ) from ORDERS;
-- Find total sales per order.
SELECT Product_Name,Quantity,Unit_Price,(Quantity*Unit_Price) as Total_Sales from Orders;
-- Calculate average order value.
SELECT AVG(Quantity*Unit_Price) as AVERAGE_PRICE from Orders;
-- Find highest product price.
SELECT Product_name,UNIT_PRICE from Orders WHERE Unit_Price =(SELECT  MAX(Unit_Price) from Orders);
-- Find lowest product price.
SELECT Product_name,UNIT_PRICE from Orders WHERE Unit_Price =(SELECT  MIN(Unit_Price) from Orders);
-- Calculate percentage discount applied.
SELECT Product_Name , ROUND(((Original_Price - Unit_Price)/Original_Price ) *100,2) as DISCOUNT from Orders;
-- Find modulus of Quantity divided by 2.
SELECT Quantity , MOD(Quantity,2) AS REMINDER from Orders;
-- Convert negative values to positive.
SELECT Quantity , ABS(QUANTITY) as POS_NUM from Orders;
-- Truncate price without rounding.(Remove Decimals Without )
SELECT Unit_Price, TRUNC(UNIT_PRICE) as REAL_VALUE from Orders;
-- Find square root of total sales.
SELECT ROUND(SQRT(SUM(Unit_Price*Quantity)),4) as SQroot,SUM(Unit_Price*Quantity) as Total from Orders;
-- Calculate exponential value of a number.
SELECT Quantity, EXP(QUANTITY) as EXP_QTY from Orders;
-- Calculate power of 2^5.
SELECT POWER(2,5) as Res from DUAL;
-- Find absolute difference between two prices.
SELECT Product_Name , ABS(Original_Price - Unit_Price) as Price_Diff from ORDERS;
-- Calculate sales growth percentage.

-- Find random number between 1 and 100.
SELECT TRUNC(DBMS_RANDOM.VALUE(1, 101)) AS Random_Number FROM DUAL;
-- Divide total sales by number of orders.
SELECT SUM(Unit_Price*Quantity)/ Count(*) as AVG_SALE_PR_ORD from Orders;
-- Find ceiling value of price.
SELECT Unit_Price, CEIL(Unit_Price)as Ceeling from Orders;
-- Find floor value of price.
SELECT Unit_Price, FLOOR(Unit_Price)as Floring from Orders;
-- Convert decimal to integer.
SELECT TRUNC(Unit_Price) as IntValue from Orders;
-- Calculate compound interest.
SELECT 
  10000 * POWER((1 + 10/100), 2) - 10000 AS Compound_Interest
FROM DUAL;

SELECT Customer_ID from ORDERS WHERE PAYMENT_MODE = 'UPI';