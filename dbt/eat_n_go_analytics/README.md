# Eat N' Go Analytics Platform

## Overview

This project delivers a modern analytics platform for Eat N' Go using Google BigQuery, dbt, Apache Airflow, and LookerStudio.

Dashboard Link : https://datastudio.google.com/reporting/af39bdea-b439-442a-90be-c5aa964ab422

We ingess raw CSV files into BigQuery, transforms them into a clean dimensional data warehouse using dbt, and produces business-ready marts to answer strategic business questions across sales, customers, products, promotions, delivery performance, and demand forecasting.

---

 Technology Stack

| Component | Technology |
|------------|------------|
| Orchestration | Apache Airflow |
| Data Warehouse | Google BigQuery |
| Transformations | dbt Core |
| Data Source | CSV Files |
| Dashboard | Looker Studio |
| Version Control | Git |

---

# Project Architecture


CSV Files
        │
        ▼
BigQuery Raw Dataset
        │
        ▼
dbt Staging Layer
        │
        ▼
Intermediate Business Layer
        │
        ▼
Dimensions & Fact Tables
        │
        ▼
Business Marts
        │
        ▼
Data Studio Dashboard


---

# Source Data

The operational datasets.

- customers.csv
- orders.csv
- order_items.csv
- products.csv
- stores.csv
- deliveries.csv

---

# dbt Project Structure


models/

├── staging/
│   └── eat_n_go/
│
├── intermediate/
│   └── eat_n_go/
│
├── marts/
│   └── eat_n_go/
│       ├── dimensions/
│       ├── facts/
│       └── reporting/
│
tests/
macros/


---

# Data Model

The warehouse follows a Kimball dimensional model.

## Dimensions

- dim_customers
- dim_products
- dim_stores
- dim_date

## Facts

- fct_orders
- fct_order_items

## Business Marts

- mart_sales_performance
- mart_product_performance
- mart_promotion_performance
- mart_delivery_performance
- mart_customer_behaviour
- mart_forecast_input
- mart_executive_dashboard

---

# Data Quality

Some of the Quality checks are : 

## Schema Tests

- Unique keys
- Not Null


## Some Business Rule Tests

- Order totals reconcile
- Line totals equal quantity × price
- No negative monetary values
- No negative delivery times
- SLA consistency checks

---

# Key Business Logic

## Customer Segmentation

Returning Customer

> Customer with more than one order.

New Customer

> Customer placing their first order.

---
## Delivery SLA

An order is considered on-time when:

Actual Delivery Minutes <= Promised Delivery Minutes

---

## Promo Orders

Promo orders are identified when:

Promo Code IS NOT NULL


# Forecasting

A simple moving average model was implemented to forecast weekly orders by store.

Forecast output is generated from the mart_forecast_input dataset.

---

# Assumptions

- Orders are uniquely identified by Order ID.
- Products are uniquely identified by Product ID.
- Customers with more than one order are classified as returning customers.
- Deliveries dataset is the source of truth for SLA metrics.
- Margin calculations are excluded because product cost data is unavailable.

---

# Future Improvements

- Incremental dbt models
- Snapshotting customer dimensions
- BigQuery partitioning & clustering
- ML forecasting using BigQuery ML
- CI/CD using GitHub Actions
- Data quality monitoring 
