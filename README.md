# Telecom-Customer-Churn-Data-Analyst-Project
Telecom Customer Churn Project
# Customer Churn Analysis using SQL & Power BI

## 📌 Project Overview

This project analyzes customer churn behavior in a telecom company using SQL and Power BI. The goal is to identify the key factors influencing customer attrition and provide actionable insights that help improve customer retention and reduce revenue loss.

The project follows a complete Data Analyst workflow, from data validation and SQL analysis to KPI development and dashboard creation.

---

## 🎯 Business Problem

Customer churn is one of the biggest challenges for subscription-based businesses. Understanding why customers leave helps organizations develop strategies to improve retention and increase profitability.

This project answers key business questions such as:

- What is the overall customer churn rate?
- Which customer segments are most likely to churn?
- How does contract type affect churn behavior?
- Does customer tenure influence customer retention?
- Do higher monthly charges increase churn risk?
- Which payment methods are associated with higher churn?

---

## 🛠️ Tech Stack

- SQL
- Power BI
- DAX
- Power Query
- Excel / CSV

---

## 📂 Dataset Information

The dataset contains telecom customer information including:

- Customer ID
- Gender
- Age
- Tenure
- Contract Type
- Monthly Charges
- Total Charges
- Internet Service
- Payment Method
- Churn Status

---

## 🔍 Data Validation & Cleaning

Performed the following quality checks:

```sql
-- Check for NULL values
SELECT *
FROM telecom_customer_churn
WHERE monthly_charges IS NULL;

SELECT *
FROM telecom_customer_churn
WHERE total_charges IS NULL;

-- Check duplicate customers
SELECT COUNT(DISTINCT customer_id)
FROM telecom_customer_churn;
```

### Data Quality Checks

✅ Missing Value Detection

✅ Duplicate Record Validation

✅ Data Type Verification

✅ Customer ID Uniqueness Check

---

## 📊 SQL Analysis Performed

### Customer Metrics

- Total Customers
- Churned Customers
- Churn Rate
- Retention Rate

### Customer Segmentation

- Churn by Gender
- Churn by Age Group
- Churn by Contract Type
- Churn by Tenure
- Churn by Monthly Charges
- Churn by Payment Method
- Churn by Internet Service

### Advanced SQL Concepts

- CASE Statements
- Aggregations
- Conditional Analysis
- Window Functions
- Ranking Functions

Example:

```sql
SELECT
    contract_type,
    COUNT(*) AS churned_customers,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS churn_rank
FROM telecom_customer_churn
WHERE churn='Yes'
GROUP BY contract_type;
```

---

## 📈 Power BI Dashboard

### Dashboard Features

✅ Total Customers KPI

✅ Churn Customers KPI

✅ Churn Rate KPI

✅ Retention Rate KPI

✅ Female Churn Rate

✅ Male Churn Rate

✅ Risk Segmentation

✅ Interactive Filters

✅ Customer Segmentation Analysis

### Dashboard Preview

![Customer Churn Dashboard](Images/churn_dashboard.png)

---

## 🔑 Key Findings

### 1. Contract Type

- Monthly contract customers have the highest churn rate.
- Long-term contracts demonstrate stronger customer retention.

### 2. Customer Tenure

- Customers with shorter tenure are more likely to churn.
- Churn decreases significantly as customer tenure increases.

### 3. Monthly Charges

- Higher monthly charges are associated with increased churn.
- Premium-paying customers show a greater risk of cancellation.

### 4. Payment Methods

- UPI users account for the highest number of churned customers.
- Credit card users have the lowest churn count.

### 5. Risk Segmentation

- 37% of customers belong to the high-risk churn category.
- Risk segmentation enables targeted retention campaigns.

---

## 📋 Business Recommendations

### Recommendation 1
Encourage customers to transition from monthly plans to longer contract durations through discounts and incentive programs.

### Recommendation 2
Focus customer retention efforts on customers with low tenure through onboarding and engagement programs.

### Recommendation 3
Analyze pricing strategies for customers with high monthly charges to improve perceived value.

### Recommendation 4
Implement loyalty and retention programs for high-risk customer groups.

### Recommendation 5
Promote automatic payment methods to improve customer retention.

---

## 📊 Skills Demonstrated

### SQL
- Data Cleaning
- Data Validation
- Aggregations
- CASE Statements
- Window Functions
- Ranking Functions

### Power BI
- Data Modeling
- DAX Measures
- KPI Development
- Interactive Dashboards
- Customer Segmentation

### Business Analysis
- Customer Churn Analysis
- Retention Analysis
- Risk Assessment
- Business Recommendations

---

## 📁 Repository Structure

```text
customer-churn-analysis-sql-powerbi/
│
├── Dataset/
│   └── telecom_customer_churn.csv
│
├── SQL/
│   ├── 01_create_table.sql
│   ├── 02_data_validation.sql
│   ├── 03_churn_analysis.sql
│   └── 04_business_queries.sql
│
├── PowerBI/
│   └── Customer_Churn_Dashboard.pbix
│
├── Images/
│   └── churn_dashboard.png
│
├── README.md
│
└── LICENSE
```

---

## 🚀 Project Outcome

This project demonstrates an end-to-end Data Analytics workflow by transforming raw customer data into actionable business insights through SQL analysis and Power BI visualization.

The analysis identified contract type, customer tenure, monthly charges, and payment methods as major factors influencing customer churn, helping businesses make data-driven retention decisions.
Sreenshot:<img width="1320" height="730" alt="Screenshot 2026-12-04 181342" src="https://github.com/user-attachments/assets/c6604ea8-3b67-4ada-97c4-3d56d7a6d6e8" />
