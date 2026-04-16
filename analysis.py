import mysql.connector
import pandas as pd
import matplotlib.pyplot as plt

# 🔹 Connect to MySQL
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root123",
    database="ecommerce"
)

# 🔹 Query: Monthly Revenue
query = """
SELECT 
    MONTH(o.order_date) AS month,
    SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;
"""

# 🔹 Load into pandas
df = pd.read_sql(query, conn)

print(df)

# 🔹 Plot graph
plt.figure()
plt.plot(df['month'], df['revenue'])
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.title("Monthly Revenue Trend")
plt.show()
