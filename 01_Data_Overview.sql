USE IBM_Churn_Analysis;

--Total Rows
SELECT COUNT(*) AS Total_Customers
FROM dbo.IBM_Churn_Analysis;

--Column names and data types
SELECT COLUMN_NAME,DATA_TYPE,CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'IBM_Churn_Analysis';

--View Sample top 10 records
SELECT TOP 10 *
FROM dbo.IBM_Churn_Analysis;

