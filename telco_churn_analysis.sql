USE TelcoChurnDB;
GO

-- 1. Overall Churn Rate & Monthly Revenue Impact (Churn = 1 means 'Yes')
SELECT 
    CASE WHEN Churn = 1 THEN 'Yes' ELSE 'No' END AS Churn_Status,
    COUNT(customerID) AS Total_Customers,
    ROUND(COUNT(customerID) * 100.0 / (SELECT COUNT(*) FROM cleaned_telco_churn), 2) AS Customer_Pct,
    ROUND(SUM(MonthlyCharges), 2) AS Monthly_Revenue_Impact
FROM cleaned_telco_churn
GROUP BY Churn;

-- 2. High-Risk Contract & Internet Service Analysis
SELECT 
    Contract,
    InternetService,
    COUNT(*) AS Total_Users,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Users,
    ROUND(SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate_Pct
FROM cleaned_telco_churn
GROUP BY Contract, InternetService
ORDER BY Churn_Rate_Pct DESC;

-- 3. Top 3 High-Value Churned Customers per Payment Method (CTE + Window Function)
WITH ChurnedRank AS (
    SELECT 
        customerID,
        PaymentMethod,
        tenure,
        MonthlyCharges,
        TotalCharges,
        DENSE_RANK() OVER (PARTITION BY PaymentMethod ORDER BY TotalCharges DESC) AS Revenue_Rank
    FROM cleaned_telco_churn
    WHERE Churn = 1
)
SELECT * FROM ChurnedRank WHERE Revenue_Rank <= 3;
