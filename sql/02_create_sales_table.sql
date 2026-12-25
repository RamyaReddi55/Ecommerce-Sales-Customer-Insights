USE ecommerce_insights;

CREATE TABLE sales (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10,4),
    CustomerID INT NULL,
    Country VARCHAR(100),
    TotalPrice DECIMAL(14,4)
);

SHOW TABLES;