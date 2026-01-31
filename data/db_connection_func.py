import mysql.connector as m

connection = m.connect (host = "localhost", user = "root", passwd = "Sql@123#", database = "studentperformance")
cursor = connection.cursor()

def student():
    x = int(input("No. of students you want to add: "))
    for i in range(x):
        s_id = int(input("Enter student id: "))
        s_name = input("Enter name of student: ")
        contact = input("Enter phone no.: ")
        email = input("Enter email: ")

        cursor.execute(
            "insert into students (s_id,s_name,contact,email) values (%s, %s, %s, %s)",
            (s_id,s_name,contact,email))
        
    connection.commit()
    print("Students inserted succesfully")

def subject():
    x = int(input("Enter the number of subjects: "))
    for i in range(x):
        sub_id = int(input("Enter subject id: "))
        sub_name = input("Enter name of subject: ")
        credit = int(input("Enter credit of the subject: "))

        cursor.execute(
            "insert into subjects (sub_id,sub_name,credit) values (%s, %s, %s)",
            (sub_id,sub_name,credit))
        
    connection.commit()
    print("Subjects added successfully")

def student_subject():
    x = int(input("Enter the number of student w.r.t subjects: "))
    for i in range(x):
        s_id = int(input("Enter student id: "))
        num_subjects = int(input("Enter number of subjects for this student: "))
        for sub_id in range(1, num_subjects+1):
            attendance = float(input("Enter percentage of attendance: "))
            internal_marks = float(input("Enter internal marks: "))
            assignment_completion = float(input("Enter the percentage of assignment completed: "))
            
            cursor.execute(
            "insert into students_subjects (s_id,sub_id,attendance,internal_marks,assignment_completion) values (%s, %s, %s, %s, %s)",
            (s_id,sub_id,attendance,internal_marks,assignment_completion))
        
    connection.commit()
    print("Performance added successfully")

ai = 'Y'
while(ai == 'y' or ai == 'Y'):

    print("""
___________________________________________
          MENU
___________________________________________
    1. ENTRY OF NEW STUDENT
    2. ENTRY OF NEW SUBJECT
    3. ENTRY OF THEIR SCORE
    4. EXIT
""")
    
    ch = eval(input("Enter the number of operations you want to perform: "))
    if ch == 1:
        student()
    elif ch == 2:
        subject()
    elif ch == 3:
        student_subject()
    elif ch == 4:
        break
    else:
        print("Invalid choice")
    print("Program ended")

    ai = input("Do you want to run the program again(Y/N): ")

cursor.execute(
"""select s.s_id, s.s_name,
avg(ss.attendance) as avg_attendance,
avg(ss.internal_marks) as avg_marks,
avg(ss.assignment_completion) as avg_assignment
from students s join students_subjects ss
on s.s_id = ss.s_id
group by s.s_id, s.s_name;""")

results = cursor.fetchall()

for row in results:
    print(row)

cursor.close()
connection.close()