# IBM Telco Customer Churn Analysis | SQL Server

## Project Overview

This project analyzes customer churn in the telecommunications industry using the IBM Telco Customer Churn dataset and Microsoft SQL Server (SSMS).

The objective is to understand customer retention, identify customer segments with higher churn rates, and discover business factors associated with customer cancellations.

SQL queries were used to perform data validation, calculate business KPIs, analyze customer demographics, compare service and contract categories, and apply advanced SQL techniques.

## Objectives

- Calculate overall customer churn and retention rates.
- Identify customer groups with higher churn rates.
- Analyze churn across contract types and payment methods.
- Understand the relationship between customer tenure and churn.
- Compare monthly charges between churned and retained customers.
- Use SQL window functions and subqueries for deeper customer analysis.
- Provide business recommendations to improve customer retention.

## Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS 20)
- SQL

## Dataset

- **Dataset:** IBM Telco Customer Churn
- **Total Records:** 7,043
- **Key Columns:** CustomerID, Gender, SeniorCitizen, Partner, Dependents, Tenure, InternetService, Contract, PaymentMethod, MonthlyCharges, TotalCharges, Churn.

## Data Preparation & Validation

Performed data quality checks using SQL:

- Checked column names and data types.
- Verified the total number of customer records.
- Checked duplicate CustomerIDs.
- Identified missing values across columns.
- Checked blank values in text columns.
- Validated monthly and total charges for negative values.
- Investigated 11 records with missing TotalCharges.
- Checked distinct values in important categorical columns.

The 11 missing TotalCharges records had zero tenure. These NULL values were retained rather than replaced with zero.

## SQL Concepts Used

- SELECT, WHERE, DISTINCT and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM, AVG, MIN and MAX
- CASE WHEN statements
- Conditional aggregation
- CAST and data type conversion
- NULL and blank value checks
- Subqueries
- Window functions: ROW_NUMBER()
- OVER() and PARTITION BY

## Business Analysis

### 1. Business KPIs
- Total customers
- Churned customers
- Retained customers
- Overall churn rate
- Retention rate
- Average monthly charges
- Average total charges

### 2. Customer Demographics Analysis
- Churn comparison by gender
- Churn comparison between senior and non-senior citizens

### 3. Contract & Payment Analysis
- Churn rates across contract types
- Churn rates across payment methods

### 4. Service Analysis
- Churn comparison by technical support availability
- Churn comparison by phone service status

### 5. Customer Segmentation
- Churn analysis across customer tenure groups
- Average tenure comparison between churned and retained customers
- Average monthly charges comparison by churn status

### 6. Advanced SQL Analysis
- Identified customers paying above the overall average monthly charges using a subquery.
- Ranked customers by monthly charges using ROW_NUMBER().
- Compared individual customer monthly charges with the average charges of their contract group using PARTITION BY.
- Identified the highest, lowest and average monthly charges.

## Key Insights

- The overall customer churn rate was **26.54%**.
- Month-to-month contracts had the highest churn rate at **42.71%**.
- Electronic check users had the highest churn rate at **45.29%**.
- Customers without technical support had a churn rate of **41.64%**.
- Customers with tenure of 0–12 months had the highest churn rate at **47.44%**.
- Churned customers had a higher average monthly charge of **74.44**, compared with **61.27** for retained customers.
- Churned customers had a lower average tenure of **17.98 months**, compared with **37.57 months** for retained customers.

## Business Recommendations

- Focus on improving retention among month-to-month contract customers through suitable long-term plan incentives.
- Investigate electronic check payment experiences and encourage convenient alternative payment options.
- Improve technical support accessibility and customer service.
- Develop onboarding and engagement programs for customers during their first 12 months.
- Review pricing and service packages for customers with higher monthly charges.

## Skills Demonstrated

- SQL querying and data validation
- Data cleaning and quality checks
- Business KPI calculation
- Customer segmentation
- Churn and retention analysis
- Subqueries and window functions
- Translating SQL findings into business recommendations

## Conclusion

This project demonstrates how SQL can be used to investigate customer churn, identify high-risk customer segments, and generate actionable business recommendations from a telecommunications dataset.
