import pandas as pd

df = pd.read_excel("data/raw/online_retail.xlsx")

print("Total Rows:", len(df))

print("Duplicate Rows:", df.duplicated().sum())

print("Negative Quantity Rows:", (df["Quantity"] < 0).sum())

print("Zero Quantity Rows:", (df["Quantity"] == 0).sum())

print("Negative Price Rows:", (df["UnitPrice"] < 0).sum())

print("Zero Price Rows:", (df["UnitPrice"] == 0).sum())

print("Cancelled Invoice Rows:",
      df["InvoiceNo"].astype(str).str.startswith("C").sum())