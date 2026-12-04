USE IBM_Churn_Analysis;

--Check duplicate Customer IDs
SELECT
    customerid,
    COUNT(*) AS Duplicate_Count
FROM dbo.IBM_Churn_Analysis
GROUP BY customerid
HAVING COUNT(*) > 1;

--Check missing values
SELECT COUNT(*) AS Total_Rows,
    SUM(CASE WHEN customerid IS NULL THEN 1 ELSE 0 END) AS Missing_CustomerID,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS Missing_Gender,
    SUM(CASE WHEN SeniorCitizen IS NULL THEN 1 ELSE 0 END) AS Missing_SeniorCitizen,
    SUM(CASE WHEN Partner IS NULL THEN 1 ELSE 0 END) AS Missing_Partner,
    SUM(CASE WHEN Dependents IS NULL THEN 1 ELSE 0 END) AS Missing_Dependents,
    SUM(CASE WHEN tenure IS NULL THEN 1 ELSE 0 END) AS Missing_Tenure,
    SUM(CASE WHEN PhoneService IS NULL THEN 1 ELSE 0 END) AS Missing_PhoneService,
    SUM(CASE WHEN MultipleLines IS NULL THEN 1 ELSE 0 END) AS Missing_MultipleLines,
    SUM(CASE WHEN InternetService IS NULL THEN 1 ELSE 0 END) AS Missing_InternetService,
    SUM(CASE WHEN OnlineSecurity IS NULL THEN 1 ELSE 0 END) AS Missing_OnlineSecurity,
    SUM(CASE WHEN OnlineBackup IS NULL THEN 1 ELSE 0 END) AS Missing_OnlineBackup,
    SUM(CASE WHEN DeviceProtection IS NULL THEN 1 ELSE 0 END) AS Missing_DeviceProtection,
    SUM(CASE WHEN TechSupport IS NULL THEN 1 ELSE 0 END) AS Missing_TechSupport,
    SUM(CASE WHEN StreamingTV IS NULL THEN 1 ELSE 0 END) AS Missing_StreamingTV,
    SUM(CASE WHEN StreamingMovies IS NULL THEN 1 ELSE 0 END) AS Missing_StreamingMovies,
    SUM(CASE WHEN Contract IS NULL THEN 1 ELSE 0 END) AS Missing_Contract,
    SUM(CASE WHEN PaperlessBilling IS NULL THEN 1 ELSE 0 END) AS Missing_PaperlessBilling,
    SUM(CASE WHEN PaymentMethod IS NULL THEN 1 ELSE 0 END) AS Missing_PaymentMethod,
    SUM(CASE WHEN MonthlyCharges IS NULL THEN 1 ELSE 0 END) AS Missing_MonthlyCharges,
    SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END) AS Missing_TotalCharges,
    SUM(CASE WHEN Churn IS NULL THEN 1 ELSE 0 END) AS Missing_Churn
FROM dbo.IBM_Churn_Analysis;

--Check blank values in text columns
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(customerid)) = '' THEN 1 ELSE 0 END) AS Blank_CustomerID,
    SUM(CASE WHEN LTRIM(RTRIM(gender)) = '' THEN 1 ELSE 0 END) AS Blank_Gender,
    SUM(CASE WHEN LTRIM(RTRIM(MultipleLines)) = '' THEN 1 ELSE 0 END) AS Blank_MultipleLines,
    SUM(CASE WHEN LTRIM(RTRIM(InternetService)) = '' THEN 1 ELSE 0 END) AS Blank_InternetService,
    SUM(CASE WHEN LTRIM(RTRIM(Contract)) = '' THEN 1 ELSE 0 END) AS Blank_Contract,
    SUM(CASE WHEN LTRIM(RTRIM(PaymentMethod)) = '' THEN 1 ELSE 0 END) AS Blank_PaymentMethod
FROM dbo.IBM_Churn_Analysis;

--Checking negative charges
SELECT *
FROM dbo.IBM_Churn_Analysis
WHERE MonthlyCharges < 0
   OR TotalCharges < 0;

--Checking 11 missing TotalCharges records
SELECT
    customerid,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn
FROM dbo.IBM_Churn_Analysis
WHERE TotalCharges IS NULL;

--Checking Categorical Values
-- Gender
SELECT DISTINCT gender
FROM dbo.IBM_Churn_Analysis;

-- Internet Service
SELECT DISTINCT InternetService
FROM dbo.IBM_Churn_Analysis;

-- Contract
SELECT DISTINCT Contract
FROM dbo.IBM_Churn_Analysis;

-- Payment Method
SELECT DISTINCT PaymentMethod
FROM dbo.IBM_Churn_Analysis;


-- Multiple Lines
SELECT DISTINCT MultipleLines
FROM dbo.IBM_Churn_Analysis;

