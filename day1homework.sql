CREATE DATABASE student_analytics;
show databases;
use student_analytics;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    gender ENUM('M', 'F'),
    birth_date DATE,
    is_active BOOLEAN
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    fee DECIMAL(10,2),
    duration_months INT
);
describe students;
describe courses;
create table enrollments(
student_id int,
course_id int,
enrollment_date date,
primary key(student_id,course_id),
foreign key(student_id)
references students(student_id),
foreign key(course_id)
references courses(course_id));
describe enrollments;
alter table students
add column email varchar(100);
describe students;
use student_analytics;
INSERT INTO students
(student_id, full_name, gender, birth_date, is_active)
VALUES
(1, 'Akhil', 'M', '2003-05-12', TRUE),
(2, 'Anu', 'F', '2004-08-20', TRUE),
(3, 'Rahul', 'M', '2002-11-15', TRUE),
(4, 'Meera', 'F', '2003-02-25', FALSE),
(5, 'Arjun', 'M', '2004-06-10', TRUE);
select * from students;
INSERT INTO courses
(course_id, course_name, fee, duration_months)
VALUES
(101, 'Python Programming', 8000.00, 3),
(102, 'Data Analytics', 12000.00, 6),
(103, 'Web Development', 10000.00, 4),
(104, 'SQL Database', 5000.00, 2),
(105, 'Machine Learning', 15000.00, 6);
select * from courses;
INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 101, '2026-10-01'),
(1, 102, '2026-10-05'),
(2, 101, '2026-10-02'),
(2, 103, '2026-10-06'),
(3, 104, '2026-10-10'),
(4, 102, '2026-10-12'),
(5, 105, '2026-10-15');
select* from enrollments;
delete from enrollments;
DELETE FROM enrollments;
SELECT * FROM enrollments;
USE student_analytics;
delete from enrollments;
DESCRIBE students;
show  students;
use student_analytics;
DELETE FROM enrollments;
DELETE FROM enrollments
WHERE student_id > 0;
select * from enrollments;
SHOW CREATE TABLE enrollments;
ALTER TABLE enrollments
DROP FOREIGN KEY enrollments_ibfk_2;
DROP TABLE courses;
SHOW TABLES;