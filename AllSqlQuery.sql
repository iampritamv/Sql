use pritam;
#1 DDL – Data Definition Language

create table 
student
(Student_ID int Primary key,
Name Varchar(30)
);

select* from student;

# Alter 

alter table student
add age int ;

alter table student 
add(Gender VARCHAR(10),
Department VARCHAR(50));

alter table student
add(City VARCHAR(50),
Marks INT);

# Drop 

DROP TABLE Employees;

DROP DATABASE CompanyDB;

# TRUNCATE 
TRUNCATE TABLE Employees;

# RENAME 
RENAME table student to Student1;
RENAME table student1 to student;

#2 DML – Data Manipulation Language
#Insert 
INSERT INTO Student VALUES
(1, 'Rahul', 21, 'Male', 'CSE', 'Delhi', 85),
(2, 'Riya', 20, 'Female', 'ECE', 'Mumbai', 78),
(3, 'Amit', 22, 'Male', 'CSE', 'Kolkata', 90),
(4, 'Sneha', 21, 'Female', 'IT', 'Delhi', 88),
(5, 'Rohan', 23, 'Male', 'ECE', 'Chennai', 76);

#UPDATE
update Student
set marks = 80 
where Name = 'riya';

#Delete 
DELETE FROM student
WHERE Name = 'Rohan';

#3 WHERE Questions
#The WHERE clause is used when you want to filter rows based on a condition.
#It tells SQL to select, update, or delete only specific records instead of the whole table.

#Q1 Find students whose marks are greater than 80
select *
from student
where marks >80;

#4 DISTINCT Questions
#It is used to remove duplicate values 
#from the result and show only unique values.

#Q1 Find Unique Departments
select Distinct(Department)
FROM student;

#5 ORDER BY 
#It is used to sort the result 
#of a query in ascending or descending 
#order based on one or more columns.

#ASC → Ascending order (default)
#DESC → Descending order

#Q1 Sort Students by Marks
select * 
from student
order by marks ASC;

#Q2 Names will appear in alphabetical order.
SELECT *
FROM student
ORDER BY Name;

#6 GROUP BY 
#is used to group rows that 
#have the same values in a column 
#so that we can perform aggregate functions 
#on each group.

#Common aggregate functions 
#used with GROUP BY:
#COUNT()
#SUM()
#AVG()
#MAX()
#MIN()

#Q1 Count Students in Each Department
select Department ,count(*) as Total
from student
group by Department;

#Q2 Average Marks by Department
select Department , avg(Marks)
from student
group by Department;

#Q3 Maximum Marks in Each Department
select Department , max(Marks)
from student
group by Department;

#7 HAVING
#HAVING is used to filter grouped results 
#after using GROUP BY.
#It is mainly used with aggregate 
#functions like
#COUNT()
#SUM()
#AVG()
#MAX()
#MIN()

#HAVING cannot be used without GROUP BY.
#WHERE filters rows before grouping
#HAVING filters groups after grouping

#Q1 Departments having more than 1 student
select Department , COUNT(*)
from student
group by Department
having count(*) > 1;

#Q2 Departments whose average marks are greater than 80
Select Department , avg(marks)
from student
group by Department
having avg(marks) > 80 ;

#Q3 Cities having more than 1 student
select city , count(*)
from student
group by city
having count(*) > 1;

#Q4 Departments with total marks greater than 160
SELECT Department, SUM(Marks)
FROM student
GROUP BY Department
HAVING SUM(Marks) > 160;

#8 LIMIT 
#is used to restrict the number of rows 
#returned in a query result.
#It is useful when you only want a few 
#records from a large table.

#Show First 3 Students 
select *
FROM student
limit 3;

#Show Top 2 Students with Highest Marks
select *
FROM student
order by marks DESC
limit 2;

#9 
#Why is OFFSET used?
#OFFSET is used to skip a specific number 
#of rows before  starting to return rows 
#in the result.

#Q1 Skip First 2 Rows
select *
FROM student
limit 3 
offset 2;

#Q2 Second Highest Marks
select *
FROM student
ORDER BY Marks DESC
limit 1 
offset 1;

#10

#BETWEEN is used to filter values within 
#a specific range.The range includes both 
#the starting and ending values.
#It can be used with:
#Numbers
#Dates
#Text (alphabetical range)

#Q1 Students with Marks Between 80 and 90
select*
from student
where marks between 80 and 90 ;

#11
#IN is used to check if a value matches 
#any value in a given list.
#It is useful when you want to filter 
#multiple values in one condition instead 
#of using many OR.

# Q1 Students from Delhi or Mumbai
select *
from student
where city in ('Delhi' , 'Mumbai');

#12

#LIKE used?
#LIKE is used to search for a pattern in a
#column.It is mainly used with text 
#(VARCHAR / CHAR) columns.
#It helps find partial matches in data.
#% Represents any number of characters
#- Represents any number of characters

#Q1 Names Starting with R
Select name
from student
where name like 'R%';

#Q2 Names ending with a
Select name
from student
where name like '%a';

#Q3 Names Containing i
Select name
from student
where name like '%i%';

#Q4 Second Letter is i
Select name
from student
where name like '_i%';

