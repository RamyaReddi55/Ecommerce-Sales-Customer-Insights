import csv

invoices = set()
products = set()
total_rows = 0

with open("data/processed/cleaned_sales.csv",
          "r", encoding="utf-8-sig") as file:

    reader = csv.DictReader(file)

    for row in reader:
        total_rows += 1
        invoices.add(row["InvoiceNo"])
        products.add(row["StockCode"])

print("Total Records:", total_rows)
print("Unique Invoices:", len(invoices))
print("Unique Products:", len(products))