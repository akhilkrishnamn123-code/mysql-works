create database training_analytics;
use training_analytics;
CREATE TABLE students (
    student_id INT,
    student_name VARCHAR(50),
    score INT,
    stipend INT
);
INSERT INTO students (student_id, student_name, score, stipend)
VALUES
(1, 'Rahul', 82, 3500),
(2, 'Anita', 68, 3000),
(3, 'Karan', 45, NULL),
(4, 'Neha', 91, 4000),
(5, 'Amit', 55, 2800),
(6, 'Pooja', 77, NULL);
select * from students;
select student_id,student_name,score,
case 
when score>= 80 then 'high'
when score>= 50 then 'medium'
else 'low'
end as performance_level 
from students;
select student_id,student_name,stipend,
if(stipend>=3000,'eligible','not eligible')as stipend_status
from students;
SELECT
    student_id,
    student_name,
    stipend,
    IFNULL(stipend, 0) AS updated_stipend
FROM students;
