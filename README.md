# Olist Digital Payment Behavior Analysis

**End-to-End Data Analytics Project | MySQL · Airbyte · BigQuery · SQL · Python**

## 1. Project Overview

This project analyzes customer payment behavior using the Olist Brazilian E-Commerce Public Dataset.

The project covers an end-to-end data workflow, starting from building an ELT (Extract, Load, Transform) pipeline to transferring data from a MySQL database into Google BigQuery using Airbyte. SQL transformations were then performed in BigQuery to prepare a consolidated analytical dataset for further analysis using Python.

The analysis focuses on understanding customer payment preferences, transaction value distributions, product category purchasing patterns, and credit card installment behavior.

By leveraging exploratory data analysis (EDA) and statistical hypothesis testing, this project aims to identify customer payment patterns and uncover opportunities to improve Olist's digital payment offerings and customer purchasing experience.

## 2. Project Architecture

The project follows an ELT architecture, separating transactional data storage from analytical workloads.

```mermaid
flowchart TD
    A["Olist CSV Dataset"] --> B["MySQL Database (OLTP)"]
    B --> C["Airbyte (Docker)"]
    C --> D["Google BigQuery (OLAP)"]
    D --> E["SQL Transformations"]
    E --> F["Consolidated Analytical Dataset"]
    F --> G["Python / Jupyter Notebook"]
    G --> H["EDA & Statistical Analysis"]
    H --> I["Business Insights & Recommendations"]
```

### Technology Stack

| Technology | Purpose |
|---|---|
| MySQL | Relational database for storing source datasets |
| Docker | Containerized deployment of Airbyte |
| Airbyte | Data integration and replication |
| Google BigQuery | Cloud data warehouse |
| SQL | Data transformation and preparation |
| Python | Exploratory data analysis and statistical testing |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SciPy | Statistical hypothesis testing |
| Jupyter Notebook | Analysis and documentation |

---

## 3. Data Engineering: ELT Pipeline

### Pipeline Overview

An ELT pipeline was developed to transfer the Olist dataset from MySQL (OLTP) into Google BigQuery (OLAP).

Airbyte was deployed using Docker to automate the extraction and loading processes, while SQL transformations were performed directly in BigQuery.

### 3.1 Source Database Setup (MySQL)

The original Olist CSV datasets were imported into MySQL, creating a relational database named `olist_oltp`.

The database contains multiple related tables, including:

- Orders
- Order Payments
- Order Items
- Products
- Customers
- Sellers
- Geolocation
- Order Reviews
- Product Category Translation

MySQL served as the source database for the ELT pipeline.

### 3.2 Airbyte Deployment Using Docker

Airbyte was deployed using Docker to provide a self-hosted data integration environment.

Airbyte was selected because it provides pre-built connectors that simplify data replication between database systems and cloud data warehouses.

### 3.3 MySQL Source Configuration

A MySQL source connector was configured in Airbyte using:

- Database host and port.
- Database name (`olist_oltp`).
- Database username and password.
- Selected tables for replication.

The connection was tested to ensure Airbyte could successfully access the source database.

### 3.4 BigQuery Destination Configuration

A Google BigQuery destination was configured using Google Cloud service account credentials.

The destination configuration included:

- Google Cloud Project ID.
- BigQuery dataset ID.
- Dataset location.
- Service account authentication.

A dataset named `olist_staging` was created in the Southeast Asia region (`asia-southeast2`) to store the replicated MySQL tables.

### 3.5 Data Synchronization

After configuring the source and destination, an Airbyte connection was established between MySQL and BigQuery.

The required database tables were selected as streams, and synchronization settings were configured to replicate the source data into BigQuery.

Airbyte handled the extraction and loading processes, transferring the selected MySQL tables while maintaining their individual table structures.

### 3.6 Data Transformation in BigQuery

Once the source tables were successfully replicated, SQL transformations were performed in BigQuery.

The transformations included:

- Joining related tables using primary and foreign key relationships.
- Combining order, payment, customer, and product information.
- Preparing a consolidated analytical dataset.
- Handling missing values and preparing relevant fields for analysis.

The resulting dataset became the primary data source for the Python analytical workflow.

### Why ELT Instead of ETL?

The ELT approach was selected because BigQuery provides scalable SQL processing capabilities that allow transformations to be performed after the data has been loaded into the warehouse.

| ETL | ELT |
|---|---|
| Extract data | Extract data |
| Transform before loading | Load raw data into warehouse |
| Load transformed data | Transform inside warehouse |

This approach preserves the original replicated data in BigQuery and allows transformations to be modified or repeated without extracting the data from MySQL again.

---

## 4. Business Understanding

### Business Background

Olist is a Brazilian e-commerce marketplace that connects customers with multiple sellers across Brazil.

As an e-commerce platform, providing convenient and flexible payment options is essential to supporting customer purchasing behavior and improving the overall shopping experience.

Customers can complete transactions through various payment methods, including credit cards, debit cards, vouchers, and boleto bancário.

Understanding how customers interact with these payment methods can help Olist evaluate its digital payment ecosystem, identify customer payment preferences, and discover opportunities to improve payment adoption and transaction performance.

This project leverages historical transaction data to investigate payment behavior and identify potential opportunities to improve Olist's digital payment strategy.

### Problem Statements

1. **Payment Method Adoption:** How do customers distribute their transactions across different payment methods, and which methods contribute most significantly to Olist's transaction activity?

2. **Payment Value Distribution:** How does transaction value differ across payment methods?

3. **Product Category Behavior:** Do customers purchasing different product categories demonstrate different payment preferences?

4. **Installment Preferences:** What is the relationship between transaction value and the number of credit card installments?

5. **Business Opportunities:** What opportunities can Olist identify to improve digital payment adoption and enhance the customer payment experience?

### Project Goals

- Evaluate payment method distribution and customer preferences.
- Analyze transaction values across different payment methods.
- Investigate the relationship between credit card installment options and purchase value.
- Identify associations between product categories and payment methods.
- Develop data-driven recommendations for improving Olist's digital payment strategy.

---

## 5. Dataset

**Source:** [Olist Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains historical e-commerce transactions from Olist, including information about orders, customers, products, sellers, and payment methods.

The analysis primarily uses the following tables:

| Table | Description |
|---|---|
| Orders | Order information and timestamps |
| Order Payments | Payment methods, payment values, and installment counts |
| Order Items | Products purchased in each order |
| Products | Product information and categories |
| Customers | Customer information and geographical details |

The original tables were integrated into a consolidated analytical dataset in BigQuery before being retrieved for Python analysis.

---

## 6. Analysis & Methodology

### 6.1 Data Preparation & Cleaning

- Retrieved the consolidated analytical dataset from Google BigQuery.
- Inspected dataset structure, data types, and missing values.
- Handled missing values in relevant analytical columns.
- Translated Portuguese product category names into English.
- Replaced missing product categories with an `unknown` label.
- Converted payment values into numeric data types.
- Prepared payment and installment variables for statistical analysis.

### 6.2 Exploratory Data Analysis

The exploratory analysis was divided into three main areas.

#### A. Payment Method Adoption

- Analyzed transaction distribution across payment methods.
- Compared median payment values between payment methods.
- Investigated payment value distributions and outliers.
- Examined differences in customer payment preferences.

#### B. Product Category Behavior

- Identified the most frequently purchased product categories for each payment method.
- Compared product category distributions across payment methods.
- Applied a Chi-Square test with Monte Carlo simulation to investigate the association between payment methods and product categories.

#### C. Credit Card Installment Preferences

- Focused on credit card transactions.
- Analyzed installment count distributions.
- Compared median payment values across installment counts.
- Applied Spearman rank correlation to investigate the relationship between payment value and installment count.

### 6.3 Statistical Hypothesis Testing

**Chi-Square Test of Independence**

Objective: Determine whether payment methods and product categories are statistically associated.

- H0: Payment method and product category are independent.
- H1: Payment method and product category are associated.

**Spearman Rank Correlation**

Objective: Investigate the monotonic relationship between credit card payment value and installment count.

- H0: There is no monotonic relationship between payment value and installment count.
- H1: There is a monotonic relationship between payment value and installment count.

Significance level: 0.05.

---

## 7. Key Findings & Insights

### Finding 1: Credit Cards Dominate Payment Method Adoption

Credit cards are the most frequently used payment method on the platform.

| Payment Method | Number of Orders | Median Payment Value |
|---|---:|---:|
| Credit Card | 74,303 | R$115.35 |
| Boleto | 19,191 | - |
| Voucher | 3,679 | R$40.09 |
| Debit Card | 1,484 | - |

Credit cards also have the highest median payment value, while vouchers have the lowest.

**Business Insight:**

Credit cards play a significant role in Olist's payment ecosystem and are commonly associated with higher-value transactions.

### Finding 2: Payment Methods Are Associated with Product Categories

A Chi-Square test using Monte Carlo simulation produced a p-value of **0.0001**.

At a 5% significance level, the null hypothesis was rejected.

This indicates a statistically significant association between payment methods and product categories.

Further exploration revealed that:

- Bed bath table products are among the most frequently purchased categories across payment methods.
- Health beauty, housewares, sports leisure, and computers accessories also appear among the most frequently purchased categories.
- The distribution of product categories differs across payment methods.

**Business Insight:**

Payment preferences are not entirely uniform across product categories, suggesting opportunities to investigate category-specific payment strategies.

### Finding 3: Higher Payment Values Are Associated with More Installments

A Spearman rank correlation test was conducted to investigate the relationship between credit card payment value and installment count.

| Statistical Metric | Result |
|---|---:|
| Spearman Correlation | 0.4732 |
| P-value | Less than 0.001 |
| Significance Level | 0.05 |
| Relationship | Moderate Positive |

The results indicate a statistically significant moderate positive monotonic relationship between payment value and installment count.

In other words, customers making higher-value purchases tend to select more credit card installments.

**Business Insight:**

Installment flexibility may help customers manage higher-value purchases by distributing their payment commitments over multiple periods.

---

## 8. Business Recommendations

Based on the findings, several opportunities can be explored to improve Olist's digital payment ecosystem.

### 1. Optimize Credit Card Payment Experience

Since credit cards dominate payment adoption and have the highest median payment value, Olist should prioritize maintaining a convenient credit card checkout experience.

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

The Chi-Square test identified a statistically significant association between payment methods and product categories.

Potential initiatives:
- Identify product categories with relatively high credit card adoption.
- Explore payment incentives for categories with lower adoption of particular payment methods.
- Develop targeted payment promotions based on observed purchasing preferences.

### 4. Conduct A/B Testing for Payment Promotions

Before implementing large-scale promotional campaigns, Olist should evaluate their effectiveness through controlled experiments.

Potential experiment:

Compare customers receiving a 0% installment promotion against customers using existing payment options.

Relevant KPIs:

- Average Order Value (AOV).
- Credit Card Adoption Rate.
- Installment Adoption Rate.
- Revenue per Order.
- Conversion Rate.
- Promotional Cost and Profitability.

The results could help determine whether installment promotions generate meaningful improvements in purchasing behavior and business performance.

---

## 9. Limitations

- The analysis uses historical observational transaction data and cannot establish causal relationships.
- Statistical significance does not necessarily indicate a strong or commercially meaningful relationship.
- Installment amounts are not necessarily equal to actual monthly billed amounts because interest and financial institution fees are not available in the dataset.
- The dataset does not provide payment gateway processing costs, authorization rates, or checkout conversion data.
- The findings describe historical customer behavior and may not represent current payment preferences.

---

## 12. Conclusion

This project demonstrates an end-to-end data analytics workflow, combining data engineering and analytical techniques to investigate customer payment behavior in an e-commerce environment.

By building an ELT pipeline using MySQL, Airbyte, and Google BigQuery, the project establishes a data infrastructure for consolidating and preparing transactional data for analytical purposes.

The subsequent exploratory data analysis and statistical testing reveal that credit cards dominate payment adoption, payment method preferences are associated with product categories, and higher-value credit card purchases tend to involve more installments.

These findings provide a foundation for exploring customer-oriented payment improvements, installment-based promotions, and data-driven digital payment strategies.

---

## References

- [Olist Brazilian E-Commerce Dataset – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- [Airbyte Documentation](https://docs.airbyte.com/)
- [Airbyte MySQL Source Connector](https://docs.airbyte.com/integrations/sources/mysql)
- [Airbyte BigQuery Destination Connector](https://docs.airbyte.com/integrations/destinations/bigquery)
- [Google BigQuery Documentation](https://cloud.google.com/bigquery/docs)
