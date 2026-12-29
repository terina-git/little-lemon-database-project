# Little Lemon Database Project
# Python database connection

import mysql.connector

# Connect to MySQL database
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="YOUR_PASSWORD",
    database="LittleLemonDB"
)

if connection.is_connected():
    print("Connected to Little Lemon Database!")

cursor = connection.cursor()

# Get maximum quantity
cursor.callproc("GetMaxQuantity")

for result in cursor.stored_results():
    print("Maximum Quantity:")
    print(result.fetchall())

cursor.close()
connection.close()

print("Database connection closed.")
