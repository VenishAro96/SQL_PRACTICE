SELECT * From Orders;
-- Find sine value of an angle.
        -- SELECT SIN(30 * (ACOS(-1) / 180)) AS sine_value FROM DUAL;
        -- SELECT SIN(30 * (PI() / 180)) AS sine_value from DUAL;
SELECT SIN(30 * (3.1415926535 / 180)) AS sine_value from DUAL;
-- Find cosine value of an angle.
SELECT COS(30 * (3.14/180)) AS COS_VALue from Dual;
-- Find tangent value.
SELECT TAN(30 * (3.14/180)) AS COS_VALue from Dual;
-- Convert degrees to radians.
SELECT 30 * (3.14/180) AS Radian from Dual;
-- Convert radians to degrees.
SELECT 100 * (180/4.14) AS Degrees from Dual;
-- Find logarithm (base 10) of a number.
SELECT LOG(10, 100) AS log_value FROM DUAL;
-- Find natural log of a number.
SELECT LN(10) AS natural_log from DUAL;
-- Find square of a number.
SELECT POWER(5, 2) AS square_value From Dual;
-- Find cube of a number.
SELECT POWER(5, 3) AS square_value From Dual;

-- Calculate factorial of a number.

-- Find greatest value among three numbers.
SELECT GREATEST(10, 25, 15) AS greatest_value from DUAL;
-- Find least value among three numbers.
SELECT LEAST(10, 25, 15) AS Least_value from DUAL;

-- Calculate variance of sales.
SELECT Variance(Quantity*Unit_Price) as Var_Value from Orders;
-- Calculate standard deviation of sales.
SELECT STDDEV(Unit_Price * Quantity) AS Sales_Std_Dev FROM Orders;
-- Find average deviation.
SELECT AVG(ABS(sales - avg_sales)) AS Avg_Deviation
FROM (
  SELECT Unit_Price * Quantity AS sales,
         (SELECT AVG(Unit_Price * Quantity) FROM Orders) AS avg_sales
  FROM Orders
);
-- Calculate geometric mean.
SELECT EXP(AVG(LN(Unit_Price * Quantity))) AS Geometric_Mean
FROM Orders
WHERE Unit_Price * Quantity > 0;
-- Calculate harmonic mean.
SELECT 
  COUNT(*) / SUM(1 / sales) AS Harmonic_Mean
FROM (
  SELECT Unit_Price * Quantity AS sales
  FROM Orders
  WHERE Unit_Price * Quantity > 0
);
-- Find sum of squares.
SELECT SUM(POWER(Unit_Price * Quantity, 2)) AS Sum_Of_Squares FROM Orders;
-- Calculate correlation between two columns.
SELECT CORR(Unit_Price, Quantity) AS Correlation FROM Orders;
-- Calculate regression slope.
SELECT REGR_SLOPE(Unit_Price, Quantity) AS Regression_Slope FROM Orders;