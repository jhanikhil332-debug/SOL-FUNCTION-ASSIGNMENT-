CREATE DATABASE student_db;
USE student_db;
CREATE TABLE Student_Performance (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(30),
    score INT,
    attendance INT,
    mentor VARCHAR(50),
    join_date DATE,
    city VARCHAR(50));
    
    INSERT INTO Student_Performance 
(student_id, name, course, score, attendance, mentor, join_date, city)
VALUES
(101, 'Aarav Mehta', 'Data Science', 88, 92, 'Dr. Sharma', '2023-06-12', 'Mumbai'),
(102, 'Riya Singh', 'Data Science', 76, 85, 'Dr. Sharma', '2023-07-01', 'Delhi'),
(103, 'Kabir Khanna', 'Python', 91, 96, 'Ms. Nair', '2023-06-20', 'Mumbai'),
(104, 'Tanvi Patel', 'SQL', 84, 89, 'Mr. Iyer', '2023-05-30', 'Bengaluru'),
(105, 'Ayesha Khan', 'Python', 67, 81, 'Ms. Nair', '2023-07-10', 'Hyderabad'),
(106, 'Dev Sharma', 'SQL', 73, 78, 'Mr. Iyer', '2023-05-28', 'Pune'),
(107, 'Arjun Verma', 'Tableau', 95, 98, 'Ms. Kapoor', '2023-06-15', 'Delhi'),
(108, 'Meera Pillai', 'Tableau', 82, 87, 'Ms. Kapoor', '2023-06-18', 'Kochi'),
(109, 'Nikhil Rao', 'Data Science', 79, 82, 'Dr. Sharma', '2023-07-05', 'Chennai'),
(110, 'Priya Desai', 'SQL', 92, 94, 'Mr. Iyer', '2023-05-27', 'Bengaluru'),
(111, 'Siddharth Jain', 'Python', 85, 90, 'Ms. Nair', '2023-07-02', 'Mumbai'),
(112, 'Sneha Kulkarni', 'Tableau', 74, 83, 'Ms. Kapoor', '2023-06-10', 'Pune'),
(113, 'Rohan Gupta', 'SQL', 89, 91, 'Mr. Iyer', '2023-05-25', 'Delhi'),
(114, 'Ishita Joshi', 'Data Science', 93, 97, 'Dr. Sharma', '2023-06-25', 'Bengaluru'),
(115, 'Yuvraj Rao', 'Python', 71, 84, 'Ms. Nair', '2023-07-12', 'Hyderabad');

select * from student_performance;

##question1: creat a ranking of student based on score (highest first )

SELECT 
    student_id,
    name,
    score,
    RANK() OVER (ORDER BY score DESC) AS rank_position
FROM Student_Performance;

##question2: show each student's sacre and the pevious student's score(based onscore order).

SELECT 
    student_id,
    name,
    score,
    LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM Student_Performance;

##question3: covert all student names to uppercase and extractthe month name from join_data.

SELECT 
    UPPER(name) AS student_name,
    MONTHNAME(join_date) AS join_month
FROM Student_Performance;

##question4: Show each student's and the next student's attandance (ordered by attendance) 

SELECT 
    name,
    attendance,
    LEAD(attendance) OVER (ORDER BY attendance) AS next_student_attendance
FROM Student_Performance;

##question5: Assign student into 4 performance groups using NTILE(). 
SELECT 
    name,
    score,
    NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM Student_Performance;

##QUESTION6: fir each course, assign a row number based on attendance (highest first). 
SELECT 
    name,
    course,
    attendance,
    ROW_NUMBER() OVER (
        PARTITION BY course 
        ORDER BY attendance DESC
    ) AS row_num
FROM Student_Performance;

##QUESTION7: Calculate number if days each student has been enrolled (Assume current date = "2025-01-01"). 

SELECT 
    name,
    join_date,
    DATEDIFF('2025-01-01', join_date) AS days_enrolled
FROM Student_Performance;

##question8: Formate join_date as "Month year" (e.g.,"June 2023"). 
SELECT 
    name,
    DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM Student_Performance;

##question9: Replace the city "mumbai" eith "MUM"for display purposees.
SELECT 
    name,
    REPLACE(city, 'Mumbai', 'MUM') AS city
FROM Student_Performance;

##QUESTION10: For each cource, find thee highest score using FIRST_VALUES(). 

SELECT 
    name,
    course,
    score,
    FIRST_VALUE(score) OVER (
        PARTITION BY course
        ORDER BY score DESC
    ) AS highest_score_in_course
FROM Student_Performance;
