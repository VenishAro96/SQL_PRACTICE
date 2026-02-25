SELECT * from ORDERS;

-- Extract year from Order_Date.
SELECT Extract(YEAR FROM Order_Date) as ORD_YEAR from Orders; -- This returns Year as NUmeric
SELECT TO_CHAR(Order_Date, 'YYYY') as ORD_YEAR1 from Orders; -- THS Returns year as String
-- Extract month from Order_Date.
        -- This returns Year as NUmeric
SELECT Extract(MONTH FROM Order_Date) as ORD_MON from Orders; 
            -- THS Returns year as String
SELECT TO_CHAR(Order_Date, 'MM') as ORD_MONT1 from Orders; 
-- Extract day from Order_Date.
SELECT Extract(DAY FROM Order_Date) as ORD_DAY from Orders;
SELECT TO_CHAR(Order_Date, 'DD') as ORD_DAY1 from Orders; 
-- Find current date.
SELECT SYSDATE as Current_date from Dual;

SELECT TO_CHAR(SYSDATE, 'MM-DD-YYYY') as Current_date from Dual;
-- Find current timestamp.
SELECT SYSTIMESTAMP from Dual;
SELECT Current_Timestamp from Dual;
-- Add 7 days to Order_Date.
SELECT Order_date , Order_date + 7 as WEEK_AFTER from Orders;
-- Subtract 30 days from Order_Date.
SELECT Order_Date , Order_date-30 as Month_Before from Orders;
-- Find difference between two dates.
SELECT Order_date ,TRUNC(SYSDATE - Order_date) as DAYS_DOFF from Orders;
-- Find number of months between two dates.
SELECT Order_date, TRUNC(MONTHS_BETWEEN (DATE '2029-12-25',Order_date)) as MONTH_DIFF from Orders;
-- Find last day of the month.
SELECT LAST_DAY(SYSDATE) from Dual;
SELECT LAST_DAY(SYSDATE),TO_CHAR(LAST_DAY(SYSDATE), 'FMDay') AS Last_Day_Name FROM DUAL;
-- Get first day of the year.
SELECT TRUNC(SYSDATE, 'YYYY'),TO_CHAR(TRUNC(SYSDATE, 'YYYY'), 'FMDay') FROM Dual;

-- Format date as 'DD-MM-YYYY'.
SELECT Order_date,TO_CHAR(Order_date,'MON-DD-YY') as Formated_date from Orders;
-- Convert string to date.
SELECT TO_DATE('25-02-2026', 'DD-MM-YYYY') AS Converted_Date FROM DUAL;
-- Convert date to string.
SELECT TO_CHAR (Order_date , 'MON-DD-YYYY') as Date_String from Orders;
-- Find week number of the year.
SELECT TO_CHAR (Order_date , 'IW') as Week_number from Orders;
-- Find day name from date.
SELECT TO_CHAR(Order_date,'FMDay') AS DAY_NAME from Orders;
-- Find quarter of the year.
SELECT TO_CHAR(SYSDATE, 'Q') as QUART from Dual;
-- Calculate age from DOB.
SELECT TRUNC(MONTHS_BETWEEN(SYSDATE,'04-JUN-1996')/12) as Age from Dual;
-- Check if date is weekend.

-- Find next Monday after a given date.
SELECT NEXT_DAY(Order_Date, 'TUESDAY') AS Next_Monday
FROM Orders;