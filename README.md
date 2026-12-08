# 📊 Telco Customer Churn & Revenue Retention Analytics

## 📌 Project Overview
An end-to-end data analytics project analyzing customer churn behavior, contract risk, and monthly revenue leakage across **7,043 telecom customers** using **Python (Pandas)**, **MS SQL Server**, and **Power BI**.

## 🛠️ Tech Stack
- **Data Cleaning & EDA:** Python (Pandas, NumPy)
- **Database Querying:** MS SQL Server (T-SQL, CTEs, Window Functions)
- **Business Intelligence & Visualization:** Power BI Desktop (DAX, Interactive Slicers)

## 🧹 Data Cleaning & Preprocessing Steps
1. **Deduplication:** Audited `customerID` for duplicate entries across 7,043 records.
2. **Data Type & Missing Value Handling:** Identified 11 hidden blank strings (`" "`) in `TotalCharges` for new subscribers (`tenure = 0`), converted to numeric, and imputed with `0`.
3. **Standardization & Feature Engineering:** Mapped `SeniorCitizen` flags (`0/1` to `No/Yes`) and engineered `Tenure_Group` cohorts (`0-1 Year`, `1-3 Years`, `3+ Years`).

## 📈 Key Business Insights
- **Overall Churn Rate:** **26.54%** (1,869 churned customers), resulting in **$139.13K** in monthly recurring revenue loss.
- **High-Risk Contracts:** **Month-to-Month** subscribers show the highest churn rate (~42.7%), compared to 1-year (~11.3%) and 2-year (~2.8%) contracts.
- **Service & Support Impact:** **Fiber Optic** customers without **Tech Support** account for the largest share of lost monthly revenue.
- **Payment Method Trend:** Customers paying via **Electronic Check** exhibit significantly higher churn than automated bank/card payments.

## 💡 Recommendations
1. Offer targeted **1-year contract upgrade discounts** to Month-to-Month customers within their first 12 months.
2. Bundle **free 3-month Tech Support** with Fiber Optic plans to reduce early-stage cancellations.
3. Incentivize auto-pay enrollment (credit card / bank transfer) to reduce Electronic Check friction.
