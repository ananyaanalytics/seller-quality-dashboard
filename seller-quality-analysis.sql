CREATE DATABASE SELLER_PROJECT;
USE SELLER_PROJECT;
SELECT * FROM Seller_Quality_Dataset;

-- 2. KPI Query (For Power BI KPI Cards)
SELECT 
COUNT(*) AS TOTAL_AUDITED,
SUM(CAST(IS_REJECTED AS INT)) AS TOTAL_REJECTED,
CAST(100 * AVG(CAST(IS_FPY AS decimal(10,4))) AS decimal(5,2)) AS FPY_PCT,
SUM(CAST(IS_PRICE_VIOLATION AS INT)) AS TOTA_PRICE_VIOLATION,
SUM(CAST(IS_TAT_BREACH AS INT)) AS TOTA_TAT_BREACHES,
SUM(CAST(IS_LIVE_ERROR AS INT)) AS TOTAL_LIVE_ERROR
FROM Seller_Quality_Dataset;

-- 3. Seller Scorecard - Main (Excel Pivot Equivalent)
WITH Seller_Totals AS (
    SELECT Seller_Name,
    COUNT(*) AS Total,
    SUM(CAST(Is_Rejected AS int)) AS Rejected,
    SUM(CAST(Is_Live_Error AS int)) AS Live_Errors
FROM Seller_Quality_Dataset
GROUP BY Seller_Name
),
Seller_Scores AS (
    SELECT *,
           100.0 - (150.0 * Rejected + 300.0 * Live_Errors) / Total
               AS Raw_Score
    FROM Seller_Totals
)
SELECT Seller_Name, Total, Rejected,
CAST(100.0 * (Total - Rejected) / Total AS decimal(5,2)) AS FPY_PCT,
Live_Errors,
CAST(Raw_Score AS decimal(10,1)) AS Quality_Score,
CASE
WHEN Raw_Score < 60 THEN 'Blacklist'
WHEN Raw_Score < 80 THEN 'Needs Improvement'
WHEN Raw_Score < 90 THEN 'Good'
ELSE 'Excellent'
END AS Status
FROM Seller_Scores
ORDER BY Raw_Score DESC, Seller_Name;

-- 4. Rejected by Category (Bar Chart Data)
SELECT Category, 
COUNT(*) as Total, 
SUM(CAST(Is_Rejected AS INT)) as Rejected,
ROUND(SUM(CAST(Is_Rejected AS INT))*100.0/COUNT(*),2) as Rejection_Pct
FROM Seller_Quality_Dataset
GROUP BY Category
ORDER BY Rejected DESC;

-- 5. Error Classification (Donut Chart)
SELECT Error_Type, 
COUNT(*) as Count,
ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM Seller_Quality_Dataset),2) as Pct
FROM Seller_Quality_Dataset
GROUP BY Error_Type;

-- 6. Daily FPY Trend (Line Chart)
SELECT
CAST(Audit_Date AS date) AS Audit_Date,
CAST(100 * AVG(CAST(Is_FPY AS decimal(10,4))) AS decimal(5,2)) AS FPY_Trend
FROM Seller_Quality_Dataset
GROUP BY CAST(Audit_Date AS date)
ORDER BY Audit_Date;

-- 7. Agent Performance (Matrix Table)
SELECT
QC_Agent,
COUNT(*) AS Reviews,
CAST(100 * AVG(CAST(Is_FPY AS decimal(10,4))) AS decimal(5,2)) AS FPY_Pct,
CAST(100 * AVG(CAST(Is_TAT_Breach AS decimal(10,4))) AS decimal(5,2)) AS TAT_Breach_Pct
FROM Seller_Quality_Dataset
GROUP BY QC_Agent
ORDER BY FPY_Pct DESC;

-- 8. ML Feature View - For Python
SELECT Title_Length,
Image_Count, 
Category, 
Marketplace, 
Seller_Name,
Is_Rejected as Label_Rejection,
Is_Live_Error as Label_LiveError
FROM Seller_Quality_Dataset;