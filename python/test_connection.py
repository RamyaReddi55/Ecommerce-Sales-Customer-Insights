import mysql.connector
from getpass import getpass

try:
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password=getpass("Enter MySQL password: "),
        database="ecommerce_insights"
    )

    if connection.is_connected():
        print("MySQL Database Connected Successfully!")

except mysql.connector.Error as e:
    print("Connection Error:", e)

finally:
    if 'connection' in locals() and connection.is_connected():
        connection.close()
        print("Connection Closed.")