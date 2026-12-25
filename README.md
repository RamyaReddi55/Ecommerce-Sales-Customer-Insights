
# E-Commerce Sales & Customer Insights Platform

## Project Overview

An end-to-end data analytics project that analyzes e-commerce sales and customer purchasing behavior using Python, MySQL, and Power BI.

The platform transforms raw transactional data into meaningful business insights through data cleaning, SQL analysis, customer segmentation, and interactive dashboards.

## Objectives

- Clean and preprocess raw transactional data.
- Analyze sales and revenue performance.
- Identify top-selling products.
- Analyze country-wise sales.
- Perform RFM customer segmentation.
- Build an interactive Power BI dashboard.

## Technologies Used

- Python
- Pandas
- MySQL
- SQL
- Power BI
- Git and GitHub

## Project Architecture

Raw Dataset → Python Data Cleaning → MySQL Database → SQL Analysis → Power BI Dashboard

## Dataset Information

- Dataset: Online Retail
- Raw Records: 541,909
- Cleaned Records: 524,878
- Unique Customers: 4,338
- Unique Products: 3,922
- Total Revenue: £10,642,110.80

The raw and processed datasets are excluded from this repository.

## Key Features

- Data quality analysis
- Data cleaning and validation
- MySQL database integration
- Sales and revenue analysis
- RFM customer segmentation
- Interactive Power BI dashboard

## Power BI Dashboard

The dashboard includes:

- Total Revenue
- Total Orders
- Total Customers
- Monthly Revenue Trend
- Country-wise Revenue
- Top 10 Products by Revenue
- Customer Segmentation
- Interactive Filters and Slicers

## Project Structure

```
Ecommerce-Sales-Customer-Insights/
│
├── dashboard/
│   ├── Ecommerce_Sales_Customer_Insights.pbix
│   └── Ecommerce_Sales_Customer_Insights.pdf
│
├── python/
│   ├── analyze_data_quality.py
│   ├── clean_dataset.py
│   ├── load_sales_to_mysql.py
│   ├── test_connection.py
│   ├── validate_cleaned_data.py
│   ├── validate_dataset.py
│   └── verify_dataset.py
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_sales_table.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_rfm_analysis.sql
│   └── 05_powerbi_views.sql
│
├── .gitignore
└── README.md
```

## How to Run

1. Clone the repository.
2. Install Python and MySQL.
3. Download the Online Retail dataset.
4. Perform data cleaning using Python.
5. Create the MySQL database and tables.
6. Load the cleaned data into MySQL.
7. Execute the SQL analysis scripts.
8. Open the dashboard using Power BI Desktop.

## Business Insights

- Identifies high-revenue products.
- Analyzes monthly sales trends.
- Identifies top-performing countries.
- Segments customers based on purchasing behavior.
- Supports data-driven business decisions.

## Author

**Ramya Reddi**

B.Tech – Computer Science and Systems Engineering

## Power BI Dashboard Preview
![E-Commerce Sales and Customer Insights Dashboard](dashboard/dashboard-preview.webp.png)
