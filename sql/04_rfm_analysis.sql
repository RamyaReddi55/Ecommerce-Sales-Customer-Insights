USE ecommerce_insights;

SELECT
    CustomerID,
    DATEDIFF(
        (SELECT DATE_ADD(MAX(InvoiceDate), INTERVAL 1 DAY)
         FROM sales),
        MAX(InvoiceDate)
    ) AS recency,
    COUNT(DISTINCT InvoiceNo) AS frequency,
    ROUND(SUM(TotalPrice), 2) AS monetary
FROM sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY monetary DESC;

-- 2. Customer Segmentation

WITH rfm AS (
    SELECT
        CustomerID,
        DATEDIFF(
            (SELECT DATE_ADD(MAX(InvoiceDate), INTERVAL 1 DAY)
             FROM sales),
            MAX(InvoiceDate)
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(TotalPrice), 2) AS monetary
    FROM sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)

SELECT
    CustomerID,
    recency,
    frequency,
    monetary,
    CASE
        WHEN recency <= 30
             AND frequency >= 10
             AND monetary >= 5000
            THEN 'Champions'

        WHEN recency <= 90
             AND frequency >= 5
            THEN 'Loyal Customers'

        WHEN recency <= 60
             AND frequency >= 2
            THEN 'Potential Loyalists'

        WHEN recency > 90
             AND frequency >= 5
            THEN 'At Risk'

        ELSE 'Others'
    END AS customer_segment
FROM rfm
ORDER BY monetary DESC;

-- 3. Segment-wise Customer Count

WITH rfm AS (
    SELECT
        CustomerID,
        DATEDIFF(
            (SELECT DATE_ADD(MAX(InvoiceDate), INTERVAL 1 DAY)
             FROM sales),
            MAX(InvoiceDate)
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(TotalPrice), 2) AS monetary
    FROM sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
),

segments AS (
    SELECT
        CustomerID,
        monetary,
        CASE
            WHEN recency <= 30
                 AND frequency >= 10
                 AND monetary >= 5000
                THEN 'Champions'

            WHEN recency <= 90
                 AND frequency >= 5
                THEN 'Loyal Customers'

            WHEN recency <= 60
                 AND frequency >= 2
                THEN 'Potential Loyalists'

            WHEN recency > 90
                 AND frequency >= 5
                THEN 'At Risk'

            ELSE 'Others'
        END AS customer_segment
    FROM rfm
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue
FROM segments
GROUP BY customer_segment
ORDER BY total_customers DESC;

USE ecommerce_insights;

CREATE OR REPLACE VIEW vw_customer_segments AS
WITH rfm AS (
    SELECT
        CustomerID,
        DATEDIFF(
            (SELECT DATE_ADD(MAX(InvoiceDate), INTERVAL 1 DAY)
             FROM sales),
            MAX(InvoiceDate)
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(TotalPrice), 2) AS monetary
    FROM sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    recency,
    frequency,
    monetary,
    CASE
        WHEN recency <= 30 AND frequency >= 10
             AND monetary >= 5000 THEN 'Champions'
        WHEN recency <= 90 AND frequency >= 5
            THEN 'Loyal Customers'
        WHEN recency <= 60 AND frequency >= 2
            THEN 'Potential Loyalists'
        WHEN recency > 90 AND frequency >= 5
            THEN 'At Risk'
        ELSE 'Others'
    END AS customer_segment
FROM rfm;