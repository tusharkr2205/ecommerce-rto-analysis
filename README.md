# E-Commerce RTO & Seller Performance Analysis
## Project Overview

This project analyzes the Olist Brazilian E-Commerce Public Dataset to identify patterns in failed order fulfillment, payment methods, seller performance, and delivery experience.

The objective is to use Python, SQL, and Tableau to uncover business insights and provide data-driven recommendations.

**Note:** The dataset does not contain an explicit RTO indicator. Cancelled and unavailable orders are used as a failed-fulfillment proxy, not confirmed RTO cases.
## Business Objectives

- Calculate the overall failed-fulfillment rate.
- Analyze failure patterns across different payment methods.
- Identify price bands associated with higher failure rates.
- Evaluate seller performance and identify high-risk sellers.
- Analyze the relationship between delivery delays and customer satisfaction.
- Develop actionable business recommendations based on the findings.


## Key Findings

- **Overall failed-fulfillment rate:** 1.24% across 99,441 orders (1,234 failed orders).
- **Payment methods:** Voucher payments had the highest failure rate at 3.13%, compared with 1.16% for credit cards.
- **Price bands:** Very high-value orders had a 0.65% failure rate, compared with 0.41%–0.47% across the other bands.
- **Seller performance:** High-risk sellers averaged a 2.91% failure rate, compared with 0.01% for low-risk sellers.
- **Delivery experience:** Late-delivered review records had an average rating of 2.57, compared with 4.29 for early deliveries.

**Statistical note:** Payment method and price band showed statistically significant but very weak associations with failed fulfillment. Delivery delays showed a much stronger relationship with lower customer ratings.


## Tools & Technologies

- **Python:** Pandas, NumPy, SciPy, Matplotlib
- **SQL:** PostgreSQL
- **Data Visualization:** Tableau Public
- **Development Tools:** Jupyter Notebook, VS Code, Git & GitHub
## Project Workflow

1. Data collection and understanding
2. Data cleaning and preprocessing using Python
3. Exploratory Data Analysis (EDA)
4. Statistical hypothesis testing
5. PostgreSQL database creation and SQL analysis
6. Business insights and interpretation
7. Dashboard development using Tableau Public
8. Data-driven business recommendations
## Key Findings

- **Total Orders:** 99,441
- **Failed Fulfillment:** 1,234 orders (1.24%).
- **Payment Method:** Voucher payments had the highest failure rate at 3.13%.
- d**Seller Performance:** Among sellers with at least 20 orders, high-risk sellers had an average failure rate of 2.91%, compared with 0.01% for low-risk sellers.
- **Delivery Experience:** Late-delivery review records had an average rating of 2.57, compared with 4.29 for early-delivery records.
- **Price Band:** Very high-value orders had a 0.65% failure rate.
## Statistical Analysis

- **Chi-Square Test:** Used to examine the association between payment methods and failed fulfillment.
- **Chi-Square Test:** Used to examine the association between price bands and failed fulfillment.
- **Mann–Whitney U Test:** Used to compare customer review scores for early and late deliveries.

The payment-method and price-band tests showed statistically significant associations, but their effect sizes were very small.

Late delivery showed a substantial association with lower customer review scores.

Statistical association does not imply causation.
## Business Recommendations

1. **Review Voucher Payments:** Investigate the higher failed-fulfillment rate associated with voucher payments.
2. **Monitor High-Risk Sellers:** Review sellers with elevated failure rates, considering their order volume before taking action.
3. **Improve Delivery Performance:** Focus on reducing delivery delays, as late deliveries are strongly associated with lower customer satisfaction.

These recommendations are exploratory and should be validated with additional operational data before implementation.
## Dashboard

[Download Tableau Workbook](dashboard/Ecommerce_RTO_Seller_Analysis.twbx)

The Tableau dashboard provides an overview of:
- Overall order volume and failed-fulfillment rate
- Monthly failed-fulfillment trends
- Failure rates by payment method
- Seller performance by risk category
- Top sellers by failure rate

![E-commerce RTO and Seller Performance Dashboard](dashboard/dashboard.png)

## Dataset

**Dataset:** Olist Brazilian E-Commerce Public Dataset  
**Source:** Kaggle

The dataset contains information about orders, customers, sellers, products, payments, reviews, and deliveries.

## Project Structure

```text
ecommerce-rto-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
├── sql/
├── dashboard/
├── reports/
└── README.md
```

## Limitations

- The dataset does not contain an explicit RTO indicator.
- Cancelled and unavailable orders are used as a failed-fulfillment proxy.
- Some sellers have limited order volumes, which can affect the reliability of their failure rates.
- Payment types may overlap within the same order.
- Statistical associations do not establish causation.
- Seller performance is measured at seller-order combination level; an order involving multiple sellers may contribute to more than one seller record.

## Author

*Tushar Kumar*  
B.Tech, Electronics and Communication Engineering  
Interested in Data Analytics, Python, SQL, and Business Intelligence.
