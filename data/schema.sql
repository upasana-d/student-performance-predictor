create database StudentPerformance;
use StudentPerformance;

create table STUDENTS (
S_id int PRIMARY KEY,
S_name varchar(50),
contact varchar(10),
email varchar(100));

insert into  STUDENTS values 
(1, "Aditya", "9823631723", "aditya2@gmail.com"),
(2, "Preeti", "9387427362", "preeti87@yahoo.com"),
(3, "Bhairav", "8374382723", "bhairav6512@gmail.com"),
(4, "Durga", "7263232723", "durga1767@yahoo.com"),
(5, "Sahil", "9237132837", "sahil1222@yahoo.com"),
(6, "Veebha", "7327627832", "veebha1298@gmail.com"), 
(7, "Sudeshna", "8138112731", "sudeshnaa212@gmail.com"),
(8, "Rohit", "7236223872", "rohit38@gmail.com"),
(9, "Arghya", "9347787348", "arghya238@yahoo.com"),
(10, "Noor", "9273223133", "noorr2343@gmail.com")
;

create table SUBJECTS (
Sub_id int PRIMARY KEY,
Sub_name varchar(50),
credits int);

insert into SUBJECTS values
(1, "Maths", 5),
(2, "Science", 4),
(3, "Computer", 3)
;

create table STUDENTS_SUBJECTS (
Ss_id int PRIMARY KEY,
S_id int,
Sub_id int,
attendance decimal (5,2),
internal_marks decimal (5,2), 
assignment_completion decimal (5,2),
FOREIGN KEY (S_id) REFERENCES STUDENTS(S_id),
FOREIGN KEY (Sub_id) REFERENCES SUBJECTS(Sub_id));

insert into STUDENTS_SUBJECTS values 
(1, 1, 1, 50, 80.4, 85),
(2, 1, 2, 60, 90.2, 83),
(3, 1, 3, 70.5, 84.5, 84),
(4, 2, 1, 75, 74.3, 90),
(5, 2, 2, 80, 90.3, 87),
(6, 2, 3, 78.2, 48, 38),
(7, 3, 1, 47, 28.3, 23),
(8, 3, 2, 73, 27, 83),
(9, 3, 3, 84, 76, 21),
(10, 4, 1, 93, 39, 35),
(11, 4, 2, 83, 13, 53),
(12, 4, 3, 43.2, 23.8, 23),
(13, 5, 1, 95, 45, 64.5),
(14, 5, 2, 33.4, 35, 75),
(15, 5, 3, 65, 76, 45),
(16, 6, 1, 85, 89, 75),
(17, 6, 2, 87.5, 85, 34),
(18, 6, 3, 39, 95, 32),
(19, 7, 1, 29, 93, 13),
(20, 7, 2, 42, 54, 12),
(21, 7, 3, 46, 64.6, 35),
(22, 8, 1, 53, 44, 57.3),
(23, 8, 2, 35, 65.5, 35),
(24, 8, 3, 53.65, 57.75, 45.6),
(25, 9, 1, 45, 45.5, 54.2),
(26, 9, 2, 79, 75, 97.7),
(27, 9, 3, 98, 86, 67.7),
(28, 10, 1, 92, 93.4, 23),
(29, 10, 2, 53, 75, 86),
(30, 10, 3, 69, 96, 46)
;

select s.s_id, s.s_name, 
AVG(ss.attendance) as average_attendance,
AVG(ss.internal_marks) as average_marks,
AVG(ss.assignment_completion) as average_assignment
from students s JOIN students_subjects ss
on s.s_id = ss.s_id
group by s.s_id, s.s_name;


select * from students;