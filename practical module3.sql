create database student_marksheet;
use student_marksheet;
create table Students(
student_ID int primary key,
Student_Name varchar(50),
Subject varchar(50),
Marks int,
Exam_Date date,
Section varchar(20));

insert into Students
values(1,'Aarav Sharma','computer', 90, '2026-12-20','A'),
(2,'Priya Singh','english' , 95, '2026-12-22','B'),
(3,'Rahul Verma','hindi', 85,'2026-12-26','C'),
(4,'Sneha Gupta','math', 89, '2026-12-24','D'),
(5,'Aditya Kumar','GK', 91, '2026-12-28','E'),
(6,'Neha Patel','GK', 86, '2026-12-28','E'),
(7,'Rohit Yadav','math', 87, '2026-12-24','D'),
(8,'Ananya Mishra','hindi', 84, '2026-12-26','C'),
(9,'Vikram Joshi','computer', 38,'2026-12-20','A'),
(10,'Pooja Rai','computer', 76, '2026-12-20','A'),
(11,'Karan Singh','computer', 45, '2026-12-20','A'),
(12,'Meera Das','hindi', 56, '2026-12-26','C'),
(13,'Arjun Nair','english', 36, '2026-12-20','B'),
(14,'Kavya Iyer', 'hindi', 68, '2026-12-26','C'),
(15,'Rakesh Pandey','computer', 37, '2026-12-20','A');

select*from students;

update Students 
set Marks = Marks + 5
where Marks between 35 and 39;

select*from Students;
delete from students
where student_ID = 15;

select*from students
order by marks desc
Limit 3;

select*
from students
where marks is null;

select 
     subject,
     round(AVG(Marks), 2) as Avereage_Marks,
     min(Marks) as highest_Marks,
     max(Marks) as lowest_Marks
from Students
group by Subject
having count(Marks) >=3;


select count(*) as students_above_85
from students
where Marks >85;

select 
      Student_Name,
      Marks,
      round(Marks / 3, 2) as rounded_value,
      cetl(Marks / 4) as celling_value,
      floor(Marks / 3) as floor_value,
      mod(Marks, 8) as Remainder
from Students
where Marks is not null;

select
	  Marks,
      Cast(Marks as decimal(5,3)) as converted_Marks,
      Date_format(Exam_Date, '%d-%m-%y') as formatted_Date,
      monthname(Exam_Date) as Exam_Month
from Students;


select
    Student_ID,
    Student_Name,
    Subject,
    Marks,
    CASE
    WHEN Marks >= 90 THEN 'A'
    WHEN Marks >= 75 THEN 'B'
    WHEN Marks >= 60 THEN 'C'
    WHEN Marks >= 33 THEN 'D'
    ELSE 'Fail'
END AS Grade
FROM Students;
