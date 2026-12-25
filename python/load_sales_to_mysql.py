import pandas as pd
import mysql.connector
from getpass import getpass

df = pd.read_csv(
    "data/processed/cleaned_sales.csv",
    dtype={"InvoiceNo": str, "StockCode": str}
)

print("Total Records:", len(df))

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=getpass("Enter MySQL password: "),
    database="ecommerce_insights"
)

cursor = connection.cursor()

query = """
INSERT INTO sales
(InvoiceNo, StockCode, Description, Quantity,
 InvoiceDate, UnitPrice, CustomerID, Country, TotalPrice)
VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
"""

batch_size = 5000

try:
    cursor.execute("SELECT COUNT(*) FROM sales")

    if cursor.fetchone()[0] > 0:
        print("Sales table is not empty. Loading stopped.")

    else:
        for start in range(0, len(df), batch_size):

            batch = df.iloc[start:start + batch_size].copy()

            batch["InvoiceDate"] = pd.to_datetime(
                batch["InvoiceDate"]
            )

            batch["CustomerID"] = batch["CustomerID"].astype("Int64")

            records = []

            for row in batch.itertuples(index=False):
                records.append((
                    str(row.InvoiceNo),
                    str(row.StockCode),
                    str(row.Description),
                    int(row.Quantity),
                    row.InvoiceDate.to_pydatetime(),
                    float(row.UnitPrice),
                    None if pd.isna(row.CustomerID) else int(row.CustomerID),
                    str(row.Country),
                    float(row.TotalPrice)
                ))

            cursor.executemany(query, records)
            connection.commit()

            print("Inserted:", start + len(records))

        print("Sales data loaded successfully!")

except Exception as e:
    connection.rollback()
    print("Loading Error:", e)

finally:
    cursor.close()
    connection.close()
    print("Connection Closed.")