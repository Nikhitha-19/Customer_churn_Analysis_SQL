use IBM_Churn_Analysis;

--At what stage of the customer lifecycle is churn highest?
SELECT CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END
ORDER BY MIN(tenure);

--Average tenure of churned and retained customers
SELECT
    CASE
        WHEN Churn = 1 THEN 'Churned'
        ELSE 'Retained'
    END AS Customer_Status,
    COUNT(*) AS Customer_Count,
    CAST(AVG(CAST(tenure AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS Average_Tenure
FROM dbo.IBM_Churn_Analysis
GROUP BY Churn;

--Average monthly charges by churn status
SELECT
    CASE
        WHEN Churn = 1 THEN 'Churned'
        ELSE 'Retained'
    END AS Customer_Status,
    COUNT(*) AS Customer_Count,
    CAST(
        AVG(CAST(MonthlyCharges AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Monthly_Charges
FROM dbo.IBM_Churn_Analysis
GROUP BY Churn;

--Find customers paying above average charges
SELECT
    customerid,
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM dbo.IBM_Churn_Analysis
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM dbo.IBM_Churn_Analysis
)
ORDER BY MonthlyCharges DESC;

--Rank customers by monthly charges
SELECT
    customerid,
    MonthlyCharges,
    Contract,
    Churn,

    ROW_NUMBER() OVER (
        ORDER BY MonthlyCharges DESC
    ) AS Customer_Rank

FROM dbo.IBM_Churn_Analysis;

--Compareing churn rates across contract types
SELECT Contract,
    COUNT(*) AS Contract_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Contract_Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)
        AS DECIMAL(5,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY Contract
ORDER BY Churn_Rate DESC;

--Find the highest and lowest monthly charges
SELECT
    MAX(MonthlyCharges) AS Highest_Monthly_Charges,
    MIN(MonthlyCharges) AS Lowest_Monthly_Charges,
    AVG(MonthlyCharges) AS Average_Monthly_Charges
FROM dbo.IBM_Churn_Analysis;

--Compare each customer's monthly charges with their contract average
SELECT customerid,Contract,MonthlyCharges,
    AVG(MonthlyCharges) OVER (
        PARTITION BY Contract
    ) AS Avg_Contract_Charges
FROM dbo.IBM_Churn_Analysis;