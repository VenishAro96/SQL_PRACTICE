-- Create Table
CREATE TABLE Orders (
    Order_ID NUMBER PRIMARY KEY,
    Order_Date DATE,
    Customer_ID VARCHAR2(10),
    Customer_Name VARCHAR2(100),
    Product_Category VARCHAR2(100),
    Product_Name VARCHAR2(150),
    Quantity NUMBER,
    Unit_Price NUMBER(10,2),
    Payment_Mode VARCHAR2(50),
    Store_Location VARCHAR2(100)
);

-- Insert Data
INSERT ALL
    INTO Orders VALUES (1001, TO_DATE('2026-02-01','YYYY-MM-DD'), 'C001', 'Ravi Kumar', 'Electronics', 'Wireless Mouse', 2, 799, 'UPI', 'Bangalore')
    INTO Orders VALUES (1002, TO_DATE('2026-02-02','YYYY-MM-DD'), 'C002', 'Sneha Reddy', 'Grocery', 'Basmati Rice 5kg', 1, 650, 'Credit Card', 'Hyderabad')
    INTO Orders VALUES (1003, TO_DATE('2026-02-03','YYYY-MM-DD'), 'C003', 'Arjun Mehta', 'Fashion', 'Men''s T-Shirt', 3, 499, 'Cash', 'Chennai')
    INTO Orders VALUES (1004, TO_DATE('2026-02-04','YYYY-MM-DD'), 'C004', 'Priya Sharma', 'Electronics', 'Bluetooth Speaker', 1, 1499, 'Debit Card', 'Mumbai')
    INTO Orders VALUES (1005, TO_DATE('2026-02-05','YYYY-MM-DD'), 'C005', 'Kiran Rao', 'Home & Kitchen', 'Mixer Grinder', 1, 2499, 'UPI', 'Bangalore')
    INTO Orders VALUES (1006, TO_DATE('2026-02-06','YYYY-MM-DD'), 'C006', 'Neha Verma', 'Beauty', 'Face Cream', 4, 299, 'Credit Card', 'Delhi')
    INTO Orders VALUES (1007, TO_DATE('2026-02-07','YYYY-MM-DD'), 'C007', 'Rahul Das', 'Grocery', 'Cooking Oil 1L', 5, 180, 'Cash', 'Kolkata')
    INTO Orders VALUES (1008, TO_DATE('2026-02-08','YYYY-MM-DD'), 'C008', 'Anjali Nair', 'Fashion', 'Women''s Jeans', 2, 1199, 'UPI', 'Kochi')
    INTO Orders VALUES (1009, TO_DATE('2026-02-09','YYYY-MM-DD'), 'C009', 'Suresh Patel', 'Electronics', 'Smartphone', 1, 15999, 'Debit Card', 'Ahmedabad')
    INTO Orders VALUES (1010, TO_DATE('2026-02-10','YYYY-MM-DD'), 'C010', 'Meena Iyer', 'Home & Kitchen', 'Pressure Cooker', 1, 1899, 'Credit Card', 'Pune')
SELECT * FROM ORDERS;

ALTER TABLE Orders
ADD Phone_Number VARCHAR2(15);
COMMIT;

UPDATE Orders
SET Phone_Number = 
    CASE Order_ID
        WHEN 1001 THEN '9876543210'
        WHEN 1002 THEN '9123456780'
        WHEN 1003 THEN '9012345678'
        WHEN 1004 THEN '9988776655'
        WHEN 1005 THEN '9090909090'
        WHEN 1006 THEN '8888888888'
        WHEN 1007 THEN '7777777777'
        WHEN 1008 THEN '9666666666'
        WHEN 1009 THEN '9555555555'
        WHEN 1010 THEN '9444444444'
    END;
-- Write a query to convert all customer names to uppercase.
SELECT Customer_Name , Upper(Customer_Name) as Upper_CUS from Orders;
-- Extract the first 5 characters from Product_Name.
SELECT Product_Name, SUBSTR(Product_Name, 1, 5) as ABBRE from Orders;
-- Find the length of each Customer_Name.
SELECT Customer_Name, length(Customer_Name) as Len_Name from Orders;
-- Replace the word "Rice" with "Premium Rice" in Product_Name.
SELECT replace(Product_Name,'Rice', 'Premium rice') as rebrand from Orders;
-- Remove leading and trailing spaces from Customer_Name.
SELECT Trim(CUSTOMER_NAME) as NO_Space from ORDERS;
-- Concatenate First_Name and Last_Name as Full_Name.
-- Find customers whose names start with 'A'.
SELECT Customer_Name from Orders Where CUSTOMER_NAME like 'A%';
-- Extract the domain name from Email_ID.
Select SUBSTR(Email,INSTR(Email,'@')+1,length(EMAIL)) as Domain from Orders;
-- Find the position of '@' in Email_ID.
SELECT INSTR(Email, '@') as POS_AT from ORDERS;
-- Reverse the Product_Name.
SELECT Product_Name , REVERSE(Product_Name) as REV_PRD from Orders;
-- Convert the first letter of each word in Product_Name to uppercase.
SELECT INITCAP(Product_Name) as CAP_One from ORDERS;
-- Extract the last 3 characters from Order_ID.
SELECT SUBSTR(Order_ID,length(Order_id)-2) as ORD_TREE from ORDERS;
-- Count how many times letter 'a' appears in Customer_Name.
SELECT CUSTOMER_NAME, length(Customer_Name)-length(Replace((lower(Customer_Name)),'a','')) as A_REP from Orders;
-- Mask the last 4 digits of a phone number.
SELECT Phone_Number,SUBSTR(Phone_Number,1,length(Phone_Number)-4) || '****' as Masked_Mun from Orders;
-- Split Full_Name into First_Name and Last_Name.
SELECT SUBSTR(Customer_Name,1 ,INSTR(CUSTOMER_NAME,' ')) as F_NAme, SUBSTR(Customer_Name, INSTR(CUSTOMER_NAME,' ')+1, Length(Customer_Name)) as S_Name from orders;
-- Remove all special characters from Product_Code.
-- Compare two columns ignoring case sensitivity.
-- Find customers whose name contains 'kumar'.
SELECT CUSTOMER_NAME from Orders Where Lower(CUSTOMER_NAME) like '%kumar%';
-- Pad Order_ID with leading zeros to make it 6 digits.
SELECT ORDER_ID , LPAD(ORDER_ID,6,0) from Orders;
-- Extract substring between two characters.
SELECT SUBSTR(Email,INSTR(Email,'@')+1,INSTR(Email,'.')) as EXXTRA from Orders;
