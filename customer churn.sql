

CREATE TABLE telecom_customer_churn (
    customer_id VARCHAR(15) PRIMARY KEY,
    gender VARCHAR(10),
    age INT,
    tenure INT,
    contract_type VARCHAR(20),
    monthly_charges NUMERIC(10,2),
    total_charges NUMERIC(10,2),
    internet_service VARCHAR(20),
    payment_method VARCHAR(20),
    churn VARCHAR(5)
);

SELECT * FROM telecom_customer_churn;

SELECT * 
FROM telecom_customer_churn
WHERE monthly_charges IS NULL ;


SELECT * 
FROM telecom_customer_churn
WHERE total_charges IS NULL;

SELECT COUNT(DISTINCT customer_id)
FROM telecom_customer_churn;
 
-- Total Customers
SELECT COUNT(customer_id) AS total_customers 
FROM telecom_customer_churn;

-- Total churned customers
SELECT COUNT(customer_id) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes';


-- Churn Rate
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM telecom_customer_churn;


-- Churn By Gender
SELECT gender,
       COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'
GROUP BY gender;

-- Churn Rate by Gender
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS churn_rate
FROM telecom_customer_churn
GROUP BY gender;

-- Churn by age group.
SELECT 
	CASE
		WHEN age <= 25 then 'young'
		WHEN age > 25 and age <= 40 then 'middle'
		WHEN age >40 then 'elder'
	END AS age_group,
COUNT(churn) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'	
GROUP BY age_group;	

-- Churn by Contract Type.
SELECT contract_type,
       COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'
GROUP BY contract_type;

-- Churn By Tenure.
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-1 Year'
        WHEN tenure <= 24 THEN '1-2 Years'
        WHEN tenure <= 48 THEN '2-4 Years'
        ELSE '4+ Years'
    END AS tenure_group,
    COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn='Yes'
GROUP BY tenure_group
ORDER BY churned_customers DESC;

-- Churn By Monthly charges
SELECT
    CASE
        WHEN monthly_charges < 30 THEN 'Low'
        WHEN monthly_charges < 70 THEN 'Medium'
        ELSE 'High'
    END AS charge_band,
    COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'
GROUP BY charge_band;

-- Churn by Internet Service.
SELECT internet_service,
       COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'
GROUP BY internet_service
ORDER BY churned_customers DESC;

-- Churn by Payment Method
SELECT payment_method,
       COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn = 'Yes'
GROUP BY payment_method
ORDER BY churned_customers DESC;

-- Churn Rate by Contract Type.
SELECT
    contract_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS churn_rate
FROM telecom_customer_churn
GROUP BY contract_type
ORDER BY churn_rate DESC;


-- Average Monthly Charges of Churned Customers.
SELECT
    AVG(monthly_charges) AS avg_monthly_charge
FROM telecom_customer_churn
WHERE churn = 'Yes';

-- Retention Rate
SELECT
    ROUND(
        100 - (
            100.0 * SUM(CASE WHEN churn='Yes' THEN 1 ELSE 0 END)
            / COUNT(*)
        ),
        2
    ) AS retention_rate
FROM telecom_customer_churn;

-- Churn rank by Contract Type
SELECT
    contract_type,
    COUNT(*) AS churned_customers,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS churn_rank
FROM telecom_customer_churn
WHERE churn='Yes'
GROUP BY contract_type;

-- High Risk Customer Segment.
SELECT
    contract_type,
    internet_service,
    COUNT(*) AS churned_customers
FROM telecom_customer_churn
WHERE churn='Yes'
GROUP BY contract_type, internet_service
ORDER BY churned_customers DESC;

SELECT customer_id, monthly_charges,
RANK() OVER (ORDER BY monthly_charges DESC) as monthly_charge_rank
FROM telecom_customer_churn;

-- Bussiness Recommendation

-- 1.Month-to-month contract customers have the highest churn.
-- 2.Customers with shorter tenure are more likely to leave.
-- 3.High monthly charges correlate with increased churn.
-- 4.Offer discounts and loyalty plans to high-risk segments.