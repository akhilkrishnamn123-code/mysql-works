create database college_analytics;
use college_analytics;
create table students_marks 
( student_id int,student_name varchar(50),
department VARCHAR(30),
marks int);
insert into students_marks
(student_id,student_name,department,marks)
values
(1, 'Arun', 'Computer Science', 85),
(2, 'Anu', 'Commerce', 78),
(3, 'Rahul', 'Computer Science', 92),
(4, 'Meera', 'Mathematics', 88),
(5, 'Akhil', 'Commerce', 75),
(6, 'Sneha', 'Computer Science', 95),
(7, 'Vishnu', 'Mathematics', 82),
(8, 'Diya', 'Commerce', 89),
(9, 'Kiran', 'Mathematics', 91),
(10, 'Amal', 'Computer Science', 80),
(11, 'Neha', 'Commerce', 84),
(12, 'Riya', 'Mathematics', 86);
select* from students_marks;
SELECT
    department,
    COUNT(student_id) AS total_students,
    AVG(marks) AS average_marks
FROM students_marks
GROUP BY department;
SELECT
    department,
    COUNT(student_id) AS total_students,
    AVG(marks) AS average_marks
FROM students_marks
GROUP BY department
ORDER BY average_marks DESC;