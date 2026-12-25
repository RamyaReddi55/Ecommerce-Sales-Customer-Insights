import pandas as pd

df = pd.read_excel("data/raw/online_retail.xlsx")

print("Original Rows:", len(df))

df = df.drop_duplicates().copy()

print("After Removing Duplicates:", len(df))

df["Description"] = df["Description"].fillna("Unknown Product")

df["InvoiceNo"] = df["InvoiceNo"].astype(str)

sales = df[
    (df["Quantity"] > 0) &
    (df["UnitPrice"] > 0) &
    (~df["InvoiceNo"].str.startswith("C"))
].copy()

sales["TotalPrice"] = sales["Quantity"] * sales["UnitPrice"]

print("Clean Sales Rows:", len(sales))
print("Excluded Rows:", len(df) - len(sales))
print("Missing CustomerID:", sales["CustomerID"].isnull().sum())

sales.to_csv(
    "data/processed/cleaned_sales.csv",
    index=False
)

print("Cleaned dataset saved successfully!")
excluded = df[
    (df["Quantity"] <= 0) |
    (df["UnitPrice"] <= 0) |
    (df["InvoiceNo"].str.startswith("C"))
].copy()

excluded.to_csv(
    "data/processed/excluded_records.csv",
    index=False
)

print("Excluded records saved successfully!")
print("Excluded records:", len(excluded))