# Project Title: Customer Segmentation & RFM Analysis Using SQL Server


# Project Overview: 
This project performs customer segmentation and RFM (Recency, Frequency, Monetary value) analysis on an e-commerce retail dataset using SQL Server. RFM analysis- how recently a customer purchased, how often a customer purchases, how much money customer spends)
The goal of the project is to analyze customer purchasing behavior and generate marketing insights for customer retention, loyalty programs, and revenue optimization, email targeting, and marketing campaigns.


# Dataset:
Dataset Source:
Online Retail Dataset from Kaggle: https://doi.org/10.24432/C5BW33.

The dataset contains:
Invoice No.
Stock Code
Description
Quantity
Invoice Date
Unit Price
Customer ID
Country


# Tools Used:

- SQL Server
- SQL Server Management Studio (SSMS)
- Kaggle Dataset
- SQL


# Project Workflow

1. Imported raw transactional dataset into SQL Server
2. Cleaned invalid and inconsistent data
3. Created clean analytical tables
4. Performed exploratory data analysis (EDA)
5. Calculated RFM metrics:
   - Recency
   - Frequency
   - Monetary
6. Scored customers using SQL window functions
7. Segmented customers into business groups
8. Generated marketing insights


# SQL Concepts Used:

- SELECT (Data Retrieval)
- WHERE (Data filtering)
- GROUP BY (Aggregation)
- ORDER BY (Sorting)
- SUM (Revenue Calculation)
- COUNT (Frequency analysis)
- DISTINCT (Remove duplicates)
- CASE WHEN (Customer Segmentation)
- TRY_CAST (Data Cleaning)
- CTEs (Structured Analysis)
- Window Functions (RFM scoring using NTILE)
- DATEDIFF() (Recency calculation)


# Customer Segmentation: the customers were divided into the segments to conclude various business insights

- Champions (Customers who purchased recently, frequently, spent a lot) 
they can be provided with VIP rewards, Premium memberships, Early product launches

- Loyal Customers (Customers who buy frequently)
they can be offered loyalty programs, subscription plans, personalised recommendations

- Big Spenders (Customers with high monetary value)
they can be shown upselling premium products, exclusive offers

- At-Risk Customers (Customers who haven't purchased recently)
they can be given discount coupons, sent re-engagement emails, retargeting ads

- Regular Customers (general customers)


# Business Insights:

- Identified high-value “Champions” customers who contribute significantly to total revenue.
- Detected at-risk customers with low recent activity, helping support customer retention strategies.
- Analyzed customer purchase frequency and spending behavior using RFM analysis.
- Identified loyal customers for loyalty programs and personalized marketing campaigns.
- Found top-selling products and high-performing regions to support inventory and marketing decisions.
- Generated customer segmentation insights to improve targeted marketing and revenue optimization.
- Demonstrated how SQL analytics can transform raw transactional data into actionable business intelligence.


Ishita Mitra