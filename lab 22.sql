-- Create Table Query
CREATE TABLE CUSTOMERS (
    ORDERID INT PRIMARY KEY,
    CNAME VARCHAR(50),
    PRODUCT VARCHAR(50),
    CATEGORY VARCHAR(50),
    AMOUNT DECIMAL(10, 2),
    ORDERYEAR INT,
    CITY VARCHAR(50)
);

-- Insert Data Queries AS
INSERT INTO CUSTOMERS (ORDERID, CNAME, PRODUCT, CATEGORY, AMOUNT, ORDERYEAR, CITY) VALUES
(101, 'RAHUL', 'LAPTOP', 'ELECTRONICS', 65000.00, 2024, 'RAJKOT'),
(102, 'PRIYA', 'MOBILE', 'ELECTRONICS', 25000.00, 2023, 'SURAT'),
(103, 'AMIT', 'TABLE', 'FURNITURE', 12000.00, 2022, 'AHMEDABAD'),
(104, 'NEHA', 'CHAIR', 'FURNITURE', 8000.00, 2024, 'BARODA'),
(105, 'VISHAL', 'TV', 'ELECTRONICS', 45000.00, 2025, 'MORBI'),
(106, 'RIYA', 'SOFA', 'FURNITURE', 30000.00, 2023, 'SURAT'),
(107, 'MEHUL', 'AC', 'ELECTRONICS', 40000.00, 2022, 'RAJKOT'),
(108, 'KRUNAL', 'BED', 'FURNITURE', 40000.00, 2025, 'JAMNAGAR');
SELECT * FROM CUSTOMERS

--1. Display top 3 highest amount orders. 
-- 1. Display top 3 highest amount orders.
WITH CTE_Top3Orders AS (
    SELECT *, 
           DENSE_RANK() OVER (ORDER BY AMOUNT DESC) AS Rank_Num 
    FROM CUSTOMERS
)
SELECT ORDERID, CNAME, PRODUCT, CATEGORY, AMOUNT, ORDERYEAR, CITY 
FROM CTE_Top3Orders 
WHERE Rank_Num <= 3;

-- 2 Display second highest order amount. 
WITH CTE_Top3Orders AS (
    SELECT *, 
           DENSE_RANK() OVER (ORDER BY AMOUNT DESC) AS Rank_Num 
    FROM CUSTOMERS
)
SELECT ORDERID, CNAME, PRODUCT, CATEGORY, AMOUNT, ORDERYEAR, CITY 
FROM CTE_Top3Orders 
WHERE Rank_Num = 2;

--3 Display customers whose order amount is greater than category average amount
WITH CTE_OrderCategoryAvg AS (
    SELECT 
        ORDERID, 
        CNAME, 
        PRODUCT, 
        CATEGORY, 
        AMOUNT, 
        ORDERYEAR, 
        CITY,
        AVG(AMOUNT) OVER (PARTITION BY CATEGORY) AS AVG_AMT
    FROM CUSTOMERS
)
SELECT ORDERID, CNAME, PRODUCT, CATEGORY, AMOUNT, ORDERYEAR, CITY 
FROM CTE_OrderCategoryAvg 
WHERE AMOUNT > AVG_AMT;


--4 Display categories having average amount greater than 30000. 
WITH CTE_OrderCategoryAvg AS (
    SELECT 
        ORDERID, 
        CNAME, 
        PRODUCT, 
        CATEGORY, 
        AMOUNT, 
        ORDERYEAR, 
        CITY,
        AVG(AMOUNT) OVER (PARTITION BY CATEGORY) AS AVG_AMT
    FROM CUSTOMERS
)
SELECT ORDERID, CNAME, PRODUCT, CATEGORY, AMOUNT, ORDERYEAR, CITY 
FROM CTE_OrderCategoryAvg 
WHERE AMOUNT > 30000;

--5 Display highest amount order from each category. 

WITH CTE_HighestAmt AS (
    SELECT ORDERID,CNAME,PRODUCT,CATEGORY,AMOUNT,ORDERYEAR,CITY,
           DENSE_RANK() OVER (PARTITION BY CATEGORY ORDER BY AMOUNT DESC) AS Rank_Num
    FROM CUSTOMERS
)
SELECT ORDERID,CNAME,PRODUCT,CATEGORY,AMOUNT,ORDERYEAR,CITY 
FROM CTE_HighestAmt
WHERE Rank_Num = 1;

--6 Display lowest amount order from each category.
WITH CTE_HighestAmt AS (
    SELECT ORDERID,CNAME,PRODUCT,CATEGORY,AMOUNT,ORDERYEAR,CITY,
           DENSE_RANK() OVER (PARTITION BY CATEGORY ORDER BY AMOUNT ASC) AS Rank_Num
    FROM CUSTOMERS
)
SELECT ORDERID,CNAME,PRODUCT,CATEGORY,AMOUNT,ORDERYEAR,CITY 
FROM CTE_HighestAmt
WHERE Rank_Num = 1 ;

-- ============================================================================
-- PART - A
-- ============================================================================

-- 7. Display categories having more than 3 orders.
SELECT CATEGORY, COUNT(*) AS Total_Orders
FROM CUSTOMERS
GROUP BY CATEGORY
HAVING COUNT(*) > 3;

-- 8. Display city-wise total order amount.
SELECT CITY, SUM(AMOUNT) AS Total_Order_Amount
FROM CUSTOMERS
GROUP BY CITY;

-- 9. Display category having highest average order amount.
SELECT TOP 1 CATEGORY, AVG(AMOUNT) AS Avg_Amount
FROM CUSTOMERS
GROUP BY CATEGORY
ORDER BY Avg_Amount DESC;

-- 10. Display cumulative order amount in ascending order of amount.
SELECT CNAME, CATEGORY, AMOUNT,
       SUM(AMOUNT) OVER (ORDER BY AMOUNT ASC) AS Cumulative_Amount
FROM CUSTOMERS;

-- ============================================================================
-- PART - B
-- ============================================================================

-- 11. Display category-wise top 2 highest amount orders.
WITH RankedOrders AS (
    SELECT *, 
           DENSE_RANK() OVER (PARTITION BY CATEGORY ORDER BY AMOUNT DESC) AS RankNum
    FROM CUSTOMERS
)
SELECT * 
FROM RankedOrders 
WHERE RankNum <= 2;

-- 12. Display customers whose amount is closest to category average amount.
WITH CategoryAvg AS (
    SELECT CATEGORY, AVG(AMOUNT) AS AvgAmount
    FROM CUSTOMERS
    GROUP BY CATEGORY
),
DistanceCalc AS (
    SELECT c.*, 
           ABS(c.AMOUNT - ca.AvgAmount) AS Diff,
           ROW_NUMBER() OVER (PARTITION BY c.CATEGORY ORDER BY ABS(c.AMOUNT - ca.AvgAmount) ASC) AS RowNum
    FROM CUSTOMERS c
    JOIN CategoryAvg ca ON c.CATEGORY = ca.CATEGORY
)
SELECT CNAME, CATEGORY, AMOUNT
FROM DistanceCalc
WHERE RowNum = 1;

-- 13. Display previous, current and next order amount together.
SELECT CNAME, AMOUNT AS Current_Amount,
       LAG(AMOUNT) OVER (ORDER BY AMOUNT) AS Previous_Amount,
       LEAD(AMOUNT) OVER (ORDER BY AMOUNT) AS Next_Amount
FROM CUSTOMERS;

-- 14. Display customers whose amount is greater than previous customer's amount.
WITH OrderComparison AS (
    SELECT CNAME, AMOUNT,
           LAG(AMOUNT) OVER (ORDER BY AMOUNT) AS Prev_Amount
    FROM CUSTOMERS
)
SELECT CNAME, AMOUNT, Prev_Amount
FROM OrderComparison
WHERE AMOUNT > Prev_Amount;

-- 15. Display customers whose rank and dense rank are different.
WITH RankedData AS (
    SELECT CNAME, AMOUNT,
           RANK() OVER (ORDER BY AMOUNT DESC) AS Rnk,
           DENSE_RANK() OVER (ORDER BY AMOUNT DESC) AS DenseRnk
    FROM CUSTOMERS
)
SELECT CNAME, AMOUNT, Rnk, DenseRnk
FROM RankedData
WHERE Rnk <> DenseRnk;

-- ============================================================================
-- PART - C
-- ============================================================================

-- 16. Display orders whose amount is neither highest nor lowest in their category.
WITH CategoryExtremes AS (
    SELECT *, 
           MAX(AMOUNT) OVER (PARTITION BY CATEGORY) AS MaxAmount,
           MIN(AMOUNT) OVER (PARTITION BY CATEGORY) AS MinAmount
    FROM CUSTOMERS
)
SELECT * 
FROM CategoryExtremes
WHERE AMOUNT <> MaxAmount AND AMOUNT <> MinAmount;

-- 17. Display category-wise difference between highest and lowest amount.
SELECT CATEGORY, 
       MAX(AMOUNT) - MIN(AMOUNT) AS Amount_Difference
FROM CUSTOMERS
GROUP BY CATEGORY;

-- 18. Display customers whose amount is greater than all FURNITURE category orders.
SELECT CNAME, AMOUNT
FROM CUSTOMERS
WHERE AMOUNT > ALL (
    SELECT AMOUNT 
    FROM CUSTOMERS 
    WHERE CATEGORY = 'FURNITURE'
);

-- 19. Display categories where all orders are above 10000.
SELECT CATEGORY
FROM CUSTOMERS
GROUP BY CATEGORY
HAVING MIN(AMOUNT) > 10000;

-- 20. Display customers whose amount difference from category topper is minimum (excluding the topper).
WITH CategoryToppers AS (
    SELECT CATEGORY, MAX(AMOUNT) AS MaxAmount
    FROM CUSTOMERS
    GROUP BY CATEGORY
),
DiffFromTopper AS (
    SELECT c.*,
           (ct.MaxAmount - c.AMOUNT) AS Diff,
           DENSE_RANK() OVER (PARTITION BY c.CATEGORY ORDER BY (ct.MaxAmount - c.AMOUNT) ASC) AS Rnk
    FROM CUSTOMERS c
    JOIN CategoryToppers ct ON c.CATEGORY = ct.CATEGORY
    WHERE c.AMOUNT < ct.MaxAmount
)
SELECT CNAME, CATEGORY, AMOUNT, Diff AS DiffFromTopper
FROM DiffFromTopper
WHERE Rnk = 1;