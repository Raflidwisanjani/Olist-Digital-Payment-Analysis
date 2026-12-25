# Olist-Digital-Payment-Analysis

## Project Overview

This project analyzes customer payment behavior using the Olist Brazilian E-Commerce dataset. The analysis focuses on understanding payment method preferences, transaction value distributions, product category purchasing patterns, and credit card installment behavior.

By leveraging exploratory data analysis (EDA) and statistical hypothesis testing, this project aims to identify customer payment patterns and uncover opportunities to improve Olist's digital payment offerings and customer purchasing experience.

## Business Understanding

As an e-commerce marketplace, Olist provides multiple payment methods, including credit cards, debit cards, vouchers, and boleto bancário.

Understanding how customers interact with these payment options is important for identifying payment preferences, evaluating transaction patterns, and improving the overall purchasing experience.

This project uses historical transaction data to investigate customer payment behavior and identify potential opportunities for optimizing Olist's digital payment strategy.

### Problem Statements

1. **Payment Method Adoption:** How do customers distribute their transactions across different payment methods, and which methods contribute most significantly to Olist's transaction activity?
2. **Payment Value Distribution:** How does transaction value differ across payment methods?
3. **Product Category Behavior:** Do customers purchasing different product categories demonstrate different payment preferences?
4. **Installment Preferences:** What is the relationship between transaction value and the number of credit card installments?
5. **Business Opportunities:** What opportunities can Olist identify to improve digital payment adoption and enhance the customer payment experience?

### Project Goals

- Evaluate payment method distribution and customer preferences.
- Analyze transaction value across different payment methods.
- Investigate the relationship between credit card installment options and purchase value.
- Identify associations between product categories and payment methods.
- Develop data-driven recommendations for improving Olist's digital payment strategy.

---

## Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset

The dataset contains historical e-commerce transactions from Olist, including information about orders, customers, products, sellers, and payment methods.

This analysis primarily uses the following data:

| Table | Description |
|---|---|
| Orders | Order information and timestamps |
| Order Payments | Payment methods, payment values, and installment counts |
| Order Items | Products purchased in each order |
| Products | Product information and categories |
| Customers | Customer information and geographical details |

The original datasets were integrated into a consolidated analytical table before being used for exploratory analysis.

---

## Tools & Technologies

- **Python:** Data analysis and statistical testing.
- **Pandas & NumPy:** Data manipulation and preprocessing.
- **Matplotlib & Seaborn:** Data visualization.
- **SciPy:** Statistical hypothesis testing.
- **Google BigQuery:** Data warehousing and SQL-based data preparation.
- **Jupyter Notebook:** Interactive analysis and documentation.

---

## Methodology

### 1. Data Preparation & Cleaning

- Connected to Google BigQuery to retrieve the consolidated Olist dataset.
- Inspected dataset structure, data types, and missing values.
- Removed records without delivered customer dates.
- Removed records with missing payment sequence values.
- Translated Portuguese product category names into English.
- Replaced missing product categories with an `unknown` label.
- Converted payment values into numeric data types.
- Replaced zero installment values with one installment for analysis.

### 2. Exploratory Data Analysis

The exploratory analysis was divided into three main areas:

**A. Payment Method Adoption**
- Analyzed transaction distribution across payment methods.
- Compared median payment values between payment methods.
- Investigated payment value distribution and outliers.
- Applied logarithmic transformation to improve visualization of highly skewed payment values.

**B. Product Category Behavior**
- Identified the most frequently purchased product categories for each payment method.
- Compared product category distributions across payment methods.
- Used a Chi-Square test with Monte Carlo simulation to investigate the association between payment methods and product categories.

**C. Credit Card Installment Preferences**
- Focused on credit card transactions, since installment payments are available through credit cards in the dataset.
- Analyzed installment count distribution.
- Compared median payment values across installment counts.
- Used Spearman rank correlation to investigate the relationship between payment value and installment count.

---

## Key Findings & Insights

### 1. Credit Cards Dominate Payment Method Adoption

Credit cards are the most frequently used payment method on the platform.

| Payment Method | Number of Orders | Median Payment Value |
|---|---:|---:|
| Credit Card | 74,303 | R$115.35 |
| Boleto | 19,191 | - |
| Voucher | 3,679 | R$40.09 |
| Debit Card | 1,484 | - |

*Note: The median values for boleto and debit card are omitted here because the corresponding figures were not included in the documented findings.*

Credit cards also have the highest median payment value, while vouchers have the lowest.

**Business Insight:** Credit cards play a significant role in Olist's payment ecosystem and are commonly associated with higher-value transactions.

### 2. Payment Methods Are Associated with Product Categories

A Chi-Square test using Monte Carlo simulation produced a p-value of **0.0001**.

At a 5% significance level, the null hypothesis was rejected.

This indicates a statistically significant association between payment methods and product categories.

Additional exploration revealed several patterns:

- Bed bath table products are among the most frequently purchased categories and contribute significantly to credit card transactions.
- Health beauty and housewares show relatively high debit card representation.
- Sports leisure and computers accessories show relatively high boleto representation.
- Bed bath table and housewares contribute significantly to voucher transactions.

**Business Insight:** Payment preferences are not entirely uniform across product categories, suggesting opportunities to investigate category-specific payment strategies.

### 3. Higher Payment Values Are Associated with More Installments

A Spearman rank correlation test was conducted to investigate the relationship between credit card payment value and installment count.

| Statistical Metric | Result |
|---|---:|
| Spearman Correlation | 0.4732 |
| P-value | Less than 0.001 |
| Significance Level | 0.05 |
| Relationship | Moderate Positive |

The results indicate a statistically significant moderate positive monotonic relationship between payment value and installment count.

In other words, customers making higher-value purchases tend to select more credit card installments.

**Business Insight:** Installment flexibility may help customers manage higher-value purchases by distributing their payment commitments over multiple periods.

---

## Business Recommendations

Based on the findings, several opportunities can be explored:

### 1. Optimize Credit Card Payment Experience

Since credit cards dominate payment adoption and have the highest median payment value, Olist should prioritize a convenient credit card checkout experience.

Potential initiatives:
- Improve the credit card checkout process.
- Provide clear information about available installment options.
- Explore partnerships with financial institutions to expand installment flexibility.

### 2. Explore Installment-Based Promotions

The positive relationship between payment value and installment count suggests an opportunity to investigate installment-based promotional campaigns.

Potential initiatives:
- Offer 0% installment promotions for purchases above a certain transaction value.
- Provide flexible installment options for selected high-value product categories.
- Test whether installment promotions encourage higher average order values.

### 3. Develop Category-Based Payment Strategies

The statistically significant association between payment methods and product categories suggests that payment preferences may differ across product categories.

Potential initiatives:
- Identify categories with relatively high credit card adoption.
- Explore payment incentives for categories with lower adoption of particular payment methods.
- Develop targeted payment promotions based on observed purchasing patterns.

### 4. Conduct A/B Testing for Payment Promotions

Before implementing large-scale promotional campaigns, Olist should evaluate their effectiveness through controlled experiments.

Potential experiment:

Compare customers receiving a 0% installment promotion with customers using existing payment options.

Relevant KPIs:
- Average Order Value (AOV)
- Credit Card Adoption Rate
- Installment Adoption Rate
- Revenue per Order
- Conversion Rate
- Promotional Cost and Profitability

The results can help determine whether installment promotions generate meaningful improvements in purchasing behavior and business performance.

## Limitations

- The analysis is based on historical observational transaction data and cannot establish causal relationships.
- Statistical significance does not necessarily indicate a strong or commercially meaningful relationship.
- Installment amounts are not necessarily equal to actual monthly billed amounts because interest and financial institution fees are not available in the dataset.
- The dataset does not provide payment gateway processing costs, authorization rates, or checkout conversion data.
- The findings describe historical customer behavior and may not represent current payment preferences.

## Conclusion

This project highlights the importance of understanding customer payment behavior when evaluating an e-commerce platform's digital payment ecosystem.

The findings indicate that credit cards dominate payment adoption, payment method preferences are associated with product categories, and higher-value credit card purchases tend to involve more installments.

These insights provide a foundation for exploring customer-oriented payment improvements, installment-based promotions, and data-driven payment strategies.
