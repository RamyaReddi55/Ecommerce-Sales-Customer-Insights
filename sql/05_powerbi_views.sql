USE ecommerce_insights;

-- Monthly Sales View

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    YEAR(InvoiceDate) AS sales_year,
    MONTH(InvoiceDate) AS sales_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate);

-- Country-wise Sales View

CREATE OR REPLACE VIEW vw_country_sales AS
SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY Country;

-- Product-wise Sales View

USE ecommerce_insights;

CREATE OR REPLACE VIEW vw_product_sales AS
SELECT
    HEX(StockCode) AS product_code_hex,
    MAX(StockCode) AS product_code,
    MAX(Description) AS product_name,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY CAST(StockCode AS BINARY);