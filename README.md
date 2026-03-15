
# Fintech Transaction Failure Analysis

## Project Overview
This project analyzes transaction failures in a fintech payment system to identify patterns in payment reliability, peak failure hours, and operational risks.  
The goal is to help fintech teams reduce transaction failures and improve payment gateway performance.

---

## Business Objectives
- Measure the **overall transaction failure rate**
- Identify **which payment methods fail the most**
- Detect **peak hours of transaction failures**
- Analyze **monthly failure trends**
- Provide **business recommendations to reduce failures**

---

## Dataset Description

| Column | Description |
|------|-------------|
| txn_id | Unique transaction identifier |
| user_id | Unique user identifier |
| txn_date | Transaction timestamp |
| amount | Transaction value |
| status | Transaction result (SUCCESS / FAILED) |
| payment_method | Payment type (UPI, CARD, WALLET) |

---

## Project Workflow

1. **Data Collection**
   - Raw transaction dataset

2. **Exploratory Data Analysis (EDA)**
   - Conducted using Python in `fintech_eda.ipynb`

3. **SQL Analysis**
   - Queries written to calculate:
     - Failure rate
     - Failures by payment method
     - Peak failure hours
     - Monthly failure trends

4. **Excel Dashboard**
   - Interactive dashboard with KPIs and charts

5. **Business Insights Report**
   - Final report summarizing findings and recommendations

---

## Key Insights

- Overall transaction failure rate is **~28%**
- **UPI contributes the highest number of failures**
- **Wallet shows the highest failure rate**
- Peak failure window occurs during **high transaction activity hours**
- Monitoring payment gateways during peak hours can reduce failures

---

## Dashboard Metrics

- Total Transactions
- Successful Transactions
- Failed Transactions
- Failure Rate
- Failure Rate by Payment Method
- Monthly Failure Trend
- Peak Failure Hour

---

## Tools & Technologies

- **Python** (Pandas, NumPy)
- **SQL** (PostgreSQL)
- **Microsoft Excel**
- **Data Visualization**
- **Jupyter Notebook**

---

## Project Structure

```
fintech-transaction-failure-analysis
│
├── data
│   └── transactions_raw.csv
│
├── notebooks
│   └── fintech_eda.ipynb
│
├── dashboards
│   └── fintech_excel_dashboard.xlsx
│
├── sql
│   └── analysis_queries.sql
│
├── reports
│   └── fintech_transaction_failure_analysis_portfolio_report.pdf
│
├── requirements.txt
│
└── README.md
```

---

## Requirements

Install dependencies:

```
pip install -r requirements.txt
```

requirements.txt includes:

- pandas
- numpy
- matplotlib
- seaborn

---

## Business Recommendations

1. Monitor payment gateway performance during peak hours.
2. Investigate high failure rates in specific payment methods.
3. Implement retry mechanisms for failed transactions.
4. Improve infrastructure scalability during high traffic periods.

---

## Author
Praveen Nalagati

Data Analyst Project – Fintech Transaction Failure Analysis
