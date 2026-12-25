import pandas as pd

df = pd.read_csv("data/processed/cleaned_sales.csv")

print("Total Rows:", len(df))

print("\nColumn Names:")
print(df.columns.tolist())

print("\nData Types:")
print(df.dtypes)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nTotal Sales:", round(df["TotalPrice"].sum(), 2))

print("\nUnique Invoices:", df["InvoiceNo"].nunique())

print("Unique Customers:", df["CustomerID"].nunique())

print("Unique Products:", df["StockCode"].nunique())

df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

print("\nStart Date:", df["InvoiceDate"].min())

print("End Date:", df["InvoiceDate"].max())