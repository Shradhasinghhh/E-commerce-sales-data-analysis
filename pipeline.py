# Import the tools we need
import pandas as pd
import sqlite3

# Read the sales file
sales = pd.read_csv("data/sales.csv")

# Remove repeated orders
sales = sales.drop_duplicates(subset="OrderID")

# Work out how much money each order made
sales["Revenue"] = sales["Quantity"] * sales["UnitPrice"]

# Save the cleaned data as a CSV for Power BI
sales.to_csv("data/sales_clean.csv", index=False)

# Save the same data into a SQLite database
connection = sqlite3.connect("ecommerce_sales.db")
sales.to_sql("sales", connection, if_exists="replace", index=False)
connection.close()

print("Done! Clean data and database have been created.")
