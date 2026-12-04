use IBM_Churn_Analysis;

--Does churn differ between male and female customers?
SELECT gender,COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY gender
ORDER BY Churn_Rate DESC;

--Are senior citizens more likely to churn?
SELECT
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS Customer_Category,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;

--Which contract type has the highest churn rate?
SELECT Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY Contract
ORDER BY Churn_Rate DESC;

--Which payment method has the highest churn rate?
SELECT PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

--Do customers without technical support have a higher churn rate?
SELECT TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY TechSupport
ORDER BY Churn_Rate DESC;

--Does Churn rate effected by phone service
SELECT
    CASE
        WHEN PhoneService = 1 THEN 'Phone Service'
        ELSE 'No Phone Service'
    END AS Phone_Service_Status,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        AS Churned_Customers,
    CAST(
        SUM(CASE WHEN Churn = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS Churn_Rate
FROM dbo.IBM_Churn_Analysis
GROUP BY PhoneService
ORDER BY Churn_Rate DESC;

