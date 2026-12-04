use IBM_Churn_Analysis;

--Total customers
SELECT
    COUNT(*) AS Total_Customers
FROM dbo.IBM_Churn_Analysis;

--Total churned customers
SELECT
    COUNT(*) AS Churned_Customers
FROM dbo.IBM_Churn_Analysis
WHERE Churn = 1;

--Total retained customers
SELECT
    COUNT(*) AS Retained_Customers
FROM dbo.IBM_Churn_Analysis
WHERE Churn = 0;

--Churn Rate and retention rate
SELECT
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate,
    CAST(
        SUM(CASE WHEN Churn = 0 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Retention_Rate
FROM dbo.IBM_Churn_Analysis;

--Average Customer Charges
SELECT
    CAST(AVG(CAST(MonthlyCharges AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS Average_Monthly_Charges,
    CAST(AVG(CAST(TotalCharges AS DECIMAL(18,2)))
        AS DECIMAL(10,2)) AS Average_Total_Charges
FROM dbo.IBM_Churn_Analysis;

