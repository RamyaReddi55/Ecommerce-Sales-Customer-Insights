USE ecommerce_insights;

SELECT
    ROUND(SUM(TotalPrice), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    COUNT(DISTINCT BINARY StockCode) AS total_products,
    SUM(Quantity) AS total_quantity
FROM sales;

-- 2. Top 10 Products by Revenue

SELECT
    BINARY StockCode AS product_code,
    MAX(Description) AS product_name,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY BINARY StockCode
ORDER BY total_revenue DESC
LIMIT 10;

USE ecommerce_insights;

SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY Country
ORDER BY total_revenue DESC;

USE ecommerce_insights;

SELECT
    YEAR(InvoiceDate) AS sales_year,
    MONTH(InvoiceDate) AS sales_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(TotalPrice), 2) AS total_revenue
FROM sales
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY sales_year, sales_month;