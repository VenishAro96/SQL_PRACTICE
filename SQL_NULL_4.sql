SELECT * From ORDERS;

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1011, NULL, 'C011', 'Vikram Singh', 'Electronics', 'Headphones', 1, 999, 'UPI', 'Delhi');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1012, DATE '2026-02-12', 'C012', NULL, 'Grocery', 'Sugar 1kg', 2, 120, 'Cash', 'Chennai');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1013, DATE '2026-02-13', 'C013', 'Anil Kumar', 'Fashion', NULL, 1, 899, 'Card', 'Mumbai');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1014, DATE '2026-02-14', 'C014', 'Pooja Sharma', 'Beauty', 'Face Wash', 3, NULL, 'UPI', 'Bangalore');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1015, NULL, 'C015', NULL, 'Home', NULL, 2, NULL, 'Cash', 'Hyderabad');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1016, DATE '2026-02-16', 'C016', 'Rajesh Kumar', 'Electronics', 'Keyboard', 1, NULL, 'UPI', 'Pune');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1017, NULL, 'C017', 'Divya Nair', 'Fashion', 'Kurti', 2, 799, 'Card', 'Kochi');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1018, DATE '2026-02-18', 'C018', NULL, 'Beauty', NULL, 1, NULL, 'Cash', 'Delhi');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1019, DATE '2026-02-19', 'C019', 'Sanjay Gupta', 'Grocery', 'Oil 1L', 3, 180, 'UPI', 'Lucknow');

-- INSERT INTO Orders 
-- (Order_ID, Order_Date, Customer_ID, Customer_Name, Product_Category, Product_Name, Quantity, Unit_Price, Payment_Mode, Store_Location)
-- VALUES (1020, NULL, 'C020', NULL, 'Electronics', NULL, 1, NULL, 'Card', 'Chennai');
-- Replace NULL price with 0.
SELECT Product_Name,NVL(Unit_Price, 0) AS Price FROM Orders;
-- Replace NULL Customer_Name with 'Unknown'.
SELECT CUSTOMER_NAME,NVL(CUSTOMER_NAME,'Unknown') as TEMP_NAME From Orders;
-- Count NULL values in Product_Name.
SELECT count(*) from Orders WHERE PRODUCT_NAME IS NULL;
-- Find rows where Order_Date is NULL.
SELECT * from Orders Where ORDER_DATE IS NULL;
-- Use COALESCE to return first non-null value.
SELECT COALESCE(Unit_Price, 0) AS Price FROM Orders;
-- Use NVL to replace NULL values.
SELECT Product_Name,NVL(Unit_Price, 0) AS Price FROM Orders;
-- Use IFNULL function.

-- Check if column is NULL.
SELECT * from Orders WHERE CUSTOMER_NAME IS NULL;
-- Check if column is NOT NULL.
SELECT * from Orders WHERE CUSTOMER_NAME IS NOT NULL;
-- Use NULLIF between two columns.
SELECT Product_Name , Unit_price,Quantity,  NULLIF(Unit_Price, Quantity) AS Results from Orders;

-- Replace blank values with NULL.
SELECT NULLIF(TRIM(Product_Name), '') AS Clean_Product_Name
FROM Orders;
-- Count non-null values.
Select Count(Unit_prices) As Non_NULL_Coun From Orders;
-- Filter records where price is NULL or 0.
SELECT * FROM Orders WHERE UNIT_PRICE IS NULL or UNIT_PRICE = 0;
-- Use CASE to handle NULL values.
SELECT Customer_Name, CASE When CUSTOMER_NAME IS NULL THEN 'Unkbnown' ELSE CUSTOMER_NAME END AS NAMES_NULL from orders;
-- Compare NULL values properly.

-- Handle NULL in aggregation.
SELECT SUM(Unit_Price) AS Total_Price FROM Orders;
-- Find average excluding NULL values.
SELECT AVG(Unit_Price) as NON_NULL_AVG from Orders;
-- Find sum ignoring NULL values.
SELECT SUM(Unit_Price) as NON_NULL_SUM from Orders;
-- Identify columns containing NULL using metadata.
-- Convert NULL to default system date.
SELECT NVL(Order_Date, SYSDATE) AS Updated_Date FROM Orders;