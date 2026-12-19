-- FinOpsFlow: starter SQL analysis queries
-- Dialect: standard SQL (minor syntax changes may be needed by your database).
-- Import Dataset/Cleaned_Data as a table named cloud_billing.

-- 1. Total cloud cost, revenue and gross margin
SELECT
    SUM(Total_Cost_USD) AS total_cloud_cost_usd,
    SUM(Revenue_USD) AS total_revenue_usd,
    SUM(Gross_Margin_USD) AS total_gross_margin_usd
FROM cloud_billing;

-- 2. Cost by cloud provider
SELECT
    Cloud_Provider,
    SUM(Total_Cost_USD) AS total_cost_usd
FROM cloud_billing
GROUP BY Cloud_Provider
ORDER BY total_cost_usd DESC;

-- 3. Cost by service
SELECT
    Service,
    SUM(Total_Cost_USD) AS total_cost_usd
FROM cloud_billing
GROUP BY Service
ORDER BY total_cost_usd DESC;

-- 4. Cost by department
SELECT
    Department,
    SUM(Total_Cost_USD) AS total_cost_usd
FROM cloud_billing
GROUP BY Department
ORDER BY total_cost_usd DESC;

-- 5. Monthly cost trend
SELECT
    EXTRACT(YEAR FROM Usage_Date) AS usage_year,
    EXTRACT(MONTH FROM Usage_Date) AS usage_month,
    SUM(Total_Cost_USD) AS monthly_cost_usd
FROM cloud_billing
GROUP BY
    EXTRACT(YEAR FROM Usage_Date),
    EXTRACT(MONTH FROM Usage_Date)
ORDER BY usage_year, usage_month;

-- 6. Unit economics
SELECT
    SUM(Total_Cost_USD) / NULLIF(SUM(Active_Customers), 0) AS weighted_cost_per_customer_usd,
    SUM(Total_Cost_USD) / NULLIF(SUM(Transactions), 0) AS weighted_cost_per_transaction_usd
FROM cloud_billing;

-- 7. Environment-wise spending
SELECT
    Environment,
    SUM(Total_Cost_USD) AS total_cost_usd
FROM cloud_billing
GROUP BY Environment
ORDER BY total_cost_usd DESC;

-- 8. Basic data-quality checks
SELECT COUNT(*) AS row_count FROM cloud_billing;

SELECT Record_ID, COUNT(*) AS duplicate_count
FROM cloud_billing
GROUP BY Record_ID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS missing_department_count
FROM cloud_billing
WHERE Department IS NULL OR TRIM(Department) = '';
