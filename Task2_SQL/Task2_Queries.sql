-- ApexPlanet Internship - Task 2
-- Day 2: SQL Basic Queries

-- 1. SELECT: Display all records
SELECT * FROM customer_churn;

-- 2. LIMIT: Display only 10 records
SELECT * FROM customer_churn
LIMIT 10;

-- 3. SELECT specific columns
SELECT CustomerID, Gender, Contract
FROM customer_churn;

-- 4. WHERE: Find male customers
SELECT *
FROM customer_churn
WHERE Gender = 'Male';

-- 5. WHERE: Monthly Charges greater than 100
SELECT *
FROM customer_churn
WHERE "Monthly Charges" > 100;

-- 6. ORDER BY: Lowest to highest
SELECT CustomerID, "Monthly Charges"
FROM customer_churn
ORDER BY "Monthly Charges" ASC;

-- 7. ORDER BY: Highest to lowest
SELECT CustomerID, "Monthly Charges"
FROM customer_churn
ORDER BY "Monthly Charges" DESC;

-- 8. LIMIT: Display first 5 customers
SELECT *
FROM customer_churn
LIMIT 5;


Step 1 – COUNT()
Count total customers:
SELECT COUNT(*)
FROM customer_churn;

Expected output: 7043
Step 2 – AVG()
Find the average monthly charge:
SELECT AVG("Monthly Charges")
FROM customer_churn;

Step 3 – SUM()
Calculate total monthly charges:
SELECT SUM("Monthly Charges")
FROM customer_churn;

Step 4 – MIN()
Find the lowest monthly charge:
SELECT MIN("Monthly Charges")
FROM customer_churn;

Step 5 – MAX()
Find the highest monthly charge:
SELECT MAX("Monthly Charges")
FROM customer_churn;

output 
AVG("Monthly Charges")
1 #64.761692460s992 i
SUM("Monthly Charges")
| 456116.6
MIN("Monthly Charges')
| 18.25
MAX("Monthly Charges")
| 118.75
i get this next


SELECT Gender, COUNT(*)
FROM customer_churn
GROUP BY Gender;
 
Gender
1 Female 3488
2 Male 3555

SELECT Gender, COUNT(*)
FROM customer_churn
GROUP BY Gender
HAVING COUNT(*) > 3000;

Gender
1 Female 3488
2 Male  3555
-- Window functions
SELECT CustomerID, "Monthly Charges",
    ROW_NUMBER() OVER (ORDER BY "Monthly Charges" DESC) AS row_num,
    RANK() OVER (ORDER BY "Monthly Charges" DESC) AS rank_num,
    LAG("Monthly Charges") OVER (ORDER BY "Monthly Charges" DESC) AS prev_charge,
    LEAD("Monthly Charges") OVER (ORDER BY "Monthly Charges" DESC) AS next_charge
FROM customer_churn
LIMIT 10;

-- Top 10 customers by revenue
SELECT CustomerID, City, "Total Charges"
FROM customer_churn
ORDER BY "Total Charges" DESC
LIMIT 10;

-- Retention rate by payment method
SELECT "Payment Method",
    COUNT(*) AS total_customers,
    ROUND(100.0 * SUM(CASE WHEN "Churn Label" = 'No' THEN 1 ELSE 0 END) / COUNT(*), 2) AS retention_rate
FROM customer_churn
GROUP BY "Payment Method"
ORDER BY retention_rate DESC;

-- Cumulative sum and moving average by tenure
WITH t AS (
    SELECT "Tenure Months" AS tenure, ROUND(SUM("Monthly Charges"), 2) AS revenue
    FROM customer_churn
    GROUP BY "Tenure Months"
)
SELECT tenure, revenue,
    ROUND(SUM(revenue) OVER (ORDER BY tenure), 2) AS cumulative_revenue,
    ROUND(AVG(revenue) OVER (ORDER BY tenure ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3
FROM t;

-- View
DROP VIEW IF EXISTS churn_summary;
CREATE VIEW churn_summary AS
SELECT Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN "Churn Label" = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(100.0 * SUM(CASE WHEN "Churn Label" = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate
FROM customer_churn
GROUP BY Contract;

-- Index
CREATE INDEX IF NOT EXISTS idx_customer_id ON customer_churn(CustomerID);

-- EXPLAIN
EXPLAIN QUERY PLAN SELECT * FROM customer_churn WHERE CustomerID = '3668-QPYBK';