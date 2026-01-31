import mysql.connector as m

def get_connection():
    return m.connect(
        host="localhost",
        user="root",
        passwd="Sql@123#",
        database="studentperformance"
    )
