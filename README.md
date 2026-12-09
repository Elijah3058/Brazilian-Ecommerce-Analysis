# Brazilian E-Commerce Data Analytics

An end-to-end data analytics project exploring customer behaviour, customer value, and delivery performance in the Brazilian e-commerce marketplace using **Python, SQL, and Power BI**.

The project combines data preparation and exploratory analysis in Python, relational data modelling and business queries in SQL, and interactive reporting in Power BI.

## Project Overview

The analysis uses the Brazilian e-commerce dataset from **Olist**. It focuses on understanding who the customers are, how they purchase, how much value they generate, and how delivery performance varies.

### Key Objectives

- Examine customer and order volumes.
- Identify one-time and repeat customers.
- Compare customer spending and order value.
- Rank high-spending customers.
- Segment customers using Recency, Frequency, and Monetary (RFM) analysis.
- Measure delivery time and compare delivery performance across customer states.
- Present the findings through an interactive Power BI report.

## Tools and Technologies

| Tool | Role in the project |
|---|---|
| Python | Data inspection, cleaning, transformation, exploratory analysis, customer metrics, and RFM segmentation |
| Pandas & NumPy | Data manipulation, aggregation, merging, and calculated customer metrics |
| Matplotlib & Seaborn | Data visualisation and exploratory charts |
| SQL | Relational table creation, joins, aggregations, and business-question queries |
| Power BI | Interactive dashboards and visual analysis |

## Project Workflow

1. **Data preparation – Python:** Imported the Olist datasets, inspected data types and missing values, converted relevant columns, and prepared data for analysis.
2. **Customer analysis – Python:** Joined customer, order, and order-item information to calculate customer-level order counts, total spending, and average order value.
3. **Customer segmentation – Python:** Calculated Recency, Frequency, and Monetary metrics, assigned scores, and grouped customers into segments.
4. **Database analysis – SQL:** Created relational tables with primary and foreign keys, then queried customer behaviour and delivery performance.
5. **Reporting – Power BI:** Developed a three-page report to communicate customer, sales, and delivery insights.

## Analysis by Tool

### 1. Python – Data Analysis

The Jupyter Notebook (`BRAZILIAN PROJECT.ipynb`) covers:

- Inspected customer, order, and order-item datasets, including data types and missing values.
- Converted date fields to datetime and adjusted the customer ZIP-code prefix data type.
- Aggregated item prices and freight values at order level.
- Joined customer and order data using customer identifiers.
- Calculated total orders, total customer spending, and average order value.
- Classified customers as one-time or repeat customers.
- Compared customer groups by revenue and average spending.
- Identified the top 10 customers by total spending.
- Performed RFM analysis using recency, frequency, and monetary value.
- Assigned customer segments: One-time, Low-value, Regular, Loyal, and High-value.
- Examined the distribution of delivery times.

**Customer loyalty result from the notebook:** 96,096 unique customers, including 2,997 repeat customers. Repeat customers represented approximately **3.12%** of the customer base.

### 2. SQL – Database and Business Queries

The SQL script (`Brazilian SQL Part.sql`) creates relational tables for:

- Customers
- Orders
- Order items
- Payments
- Products
- Reviews
- Sellers
- Geolocation
- Product category translations

Primary keys and foreign-key relationships are defined where applicable to connect the data.

The business queries investigate:

1. Total unique customers.
2. Total orders.
3. Repeat customers and their order counts.
4. Number of repeat customers.
5. Repeat-customer percentage.
6. Cities with the most customers.
7. Cities with the most orders.
8. Average delivery time.
9. States with the longest average delivery times.

### 3. Power BI – Interactive Dashboard

The Power BI report (`Brazilian PowerBI Part.pbix`) contains three report pages:

| Report page | Focus |
|---|---|
| **Customer Overview** | Customer distribution and customer-related metrics |
| **Sales and Customer Value** | Sales trends and customer value analysis |
| **Delivery Performance** | Delivery-time patterns and delivery performance |

The report brings the analysis together in a visual format to support exploration of customer activity, sales performance, and delivery outcomes.

## Key Findings

- The notebook identifies **96,096 unique customers** and **2,997 repeat customers**.
- Repeat customers account for approximately **3.12%** of unique customers.
- The notebook's RFM segmentation classifies customers into five groups, with one-time customers forming the largest segment.
- The SQL analysis examines customer concentration by city and delivery time by state.
- The Power BI report organises the findings into customer, sales/value, and delivery-performance views.

## Repository Contents

```text
.
├── Brazilian SQL Part.sql
├── BRAZILIAN PROJECT.ipynb
├── Brazilian PowerBI Part.pbix
└── README.md
```

## How to Use

### Python Notebook

1. Download or clone this repository.
2. Install the required libraries:

   ```bash
   pip install pandas numpy matplotlib seaborn jupyter
   ```

3. Download the Olist dataset files used by the notebook.
4. Update the CSV file paths in the notebook to match the location of your dataset files.
5. Run `BRAZILIAN PROJECT.ipynb` in Jupyter Notebook or JupyterLab.

### SQL Script

1. Set up a PostgreSQL database.
2. Import the relevant Olist CSV files into the tables defined in `Brazilian SQL Part.sql`, respecting the table relationships and import order.
3. Run the script to create the tables and execute the business analysis queries.

### Power BI Report

Open `Brazilian PowerBI Part.pbix` in Power BI Desktop. If prompted, update the data-source paths or credentials to match your local dataset setup, then refresh the report.

## Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset.

The project works with multiple related marketplace tables, including customers, orders, order items, payments, products, reviews, sellers, and geolocation data. The original dataset files are not included in this repository; obtain them from the dataset provider and configure the paths in the notebook and Power BI report.

## Notes

- The Python notebook currently contains local file paths. These must be updated before running it on another computer.
- The SQL script includes a repeat-customer percentage query using the values `2,997` and `96,096`; these correspond to the counts reported in the notebook. If the dataset or filters change, recalculate the percentage from the current query results.
- The Power BI report may require its data sources to be reconnected after opening it on another system.

---

*This project demonstrates an applied workflow for analysing e-commerce data, from data preparation and querying to customer segmentation and dashboard reporting.*
