CREATE DATABASE customer_churn_analysis;

USE customer_churn_analysis;

SELECT COUNT(*) FROM customer_churn;

SELECT COUNT(*)
FROM customer_churn
WHERE TRIM(TotalCharges) = '';  

SELECT COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE Churn = 'Yes';

SELECT COUNT(*) AS Retained_Customers
FROM customer_churn
WHERE Churn = 'No';

SELECT
ROUND(
COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100 / COUNT(*),
2
) AS Churn_Rate_Percentage
FROM customer_churn;

SELECT
Churn,
COUNT(*) AS Customer_Count
FROM customer_churn
GROUP BY Churn;

SELECT
Gender,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY Gender;

SELECT
SeniorCitizen,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY SeniorCitizen;

SELECT
Contract,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY Contract
ORDER BY Churned_Customers DESC;

SELECT
InternetService,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY InternetService
ORDER BY Churned_Customers DESC;

SELECT
PaymentMethod,
COUNT(*) AS Total_Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned_Customers
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churned_Customers DESC;

SELECT
    TenureGroup,
    COUNT(*) AS Total_Customers,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) AS Churned_Customers
FROM customer_churn
GROUP BY TenureGroup
ORDER BY TenureGroup;

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY Churn;

SELECT
    Churn,
    ROUND(AVG(CAST(TotalCharges AS DECIMAL(10,2))), 2) AS Avg_Total_Charges
FROM customer_churn
WHERE TRIM(TotalCharges) <> ''
GROUP BY Churn;

SELECT
    customerID,
    Tenure,
    Contract,
    MonthlyCharges,
    CAST(TotalCharges AS DECIMAL(10,2)) AS TotalCharges
FROM customer_churn
WHERE TRIM(TotalCharges) <> ''
ORDER BY CAST(TotalCharges AS DECIMAL(10,2)) DESC
LIMIT 10;

SELECT
    Contract,
    ROUND(AVG(MonthlyCharges), 2) AS Avg_Monthly_Charges
FROM customer_churn
GROUP BY Contract
ORDER BY Avg_Monthly_Charges DESC;

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) AS Churned_Customers,
    ROUND(
        COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY Contract
ORDER BY Churn_Rate DESC;

SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) AS Churned_Customers,
    ROUND(
        COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY InternetService
ORDER BY Churn_Rate DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) AS Churned_Customers,
    ROUND(
        COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

SELECT
    Churn,
    ROUND(AVG(Tenure),2) AS Avg_Tenure
FROM customer_churn
GROUP BY Churn;

SELECT
    customerID,
    Contract,
    InternetService,
    MonthlyCharges,
    CAST(TotalCharges AS DECIMAL(10,2)) AS TotalCharges
FROM customer_churn
WHERE TRIM(TotalCharges) <> ''
ORDER BY CAST(TotalCharges AS DECIMAL(10,2)) DESC
LIMIT 10;
