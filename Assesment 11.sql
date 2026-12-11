CREATE DATABASE CollegeDB;

USE CollegeDB;

CREATE TABLE Departments (
    dept_id INT,
    dept_name VARCHAR(50),
    hod_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    dept_id INT,
    marks INT,
    admission_date DATE
);

INSERT INTO Departments VALUES
(101, 'Computer Science', 'Arun Kumar', 'Block A'),
(102, 'Information Technology', 'Priya', 'Block B'),
(103, 'Electronics', 'Karthik', 'Block C'),
(104, 'Mechanical', 'Ramesh', 'Block D'),
(105, 'Commerce', 'Divya', 'Block E');

INSERT INTO Students VALUES
(1, 'Arun', 21, 'Male', 'Chennai', 101, 92, '2025-06-10'),
(2, 'Priya', 22, 'Female', 'Bangalore', 102, 85, '2025-06-12'),
(3, 'Kavin', 20, 'Male', 'Chennai', 101, 76, '2025-06-15'),
(4, 'Divya', 21, 'Female', 'Madurai', 103, 89, '2025-06-18'),
(5, 'Rahul', 23, 'Male', 'Coimbatore', 104, 65, '2025-06-20'),
(6, 'Sneha', 20, 'Female', 'Chennai', 102, 95, '2025-06-22'),
(7, 'Vijay', 22, 'Male', 'Salem', 105, 55, '2025-06-25'),
(8, 'Meena', 21, 'Female', 'Bangalore', 103, 82, '2025-06-28'),
(9, 'Ajay', 23, 'Male', 'Madurai', 101, 45, '2025-07-01'),
(10, 'Nisha', 20, 'Female', 'Chennai', 105, 88, '2025-07-05');

Select * FROM Students;

SELECT student_name, city, marks
FROM Students;

select distinct city from Students;

Select * FROM Students where marks > 80;

Select * FROM Students where marks BETWEEN 60 and 90;

Select * FROM Students WHERE city = 'Chennai' OR city = 'Bangalore';
Select * FROM Students WHERE student_name LIKE 'A%';
Select * FROM Students WHERE student_name LIKE '%i%';

Select * FROM Students ORDER BY marks DESC;

Select COUNT(*) AS Result FROM Students;
Select AVG(marks) AS Average_Marks FROM Students;
Select MIN(marks) AS Minimum_Mark FROM Students;
Select MAX(marks) AS Maximum_Marks FROM Students;

Select city,COUNT(*) AS Result FROM Students group by city;

Select dept_id, COUNT(*) AS Result FROM Students
GROUP BY dept_id
HAVING COUNT(*) > 1;

Select UPPER(student_name) AS Student_Name
FROM Students;

Select s.student_name,d.dept_name from Students s inner join Departments d
ON S.dept_id = d.dept_id;

  Select d.dept_id,d.dept_name,s.student_name FROM Departments d left join Students s
ON d.dept_id = s.dept_id;

Select student_name AS Student_Name,
    marks AS Total_Mark
FROM Students;





