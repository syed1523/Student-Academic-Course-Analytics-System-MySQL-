-- Step 1: Create database
CREATE DATABASE StudentAnalytics;
USE StudentAnalytics;

-- Step 2: Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(30)
);

-- Step 3: Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credits INT
);

-- Step 4: Create Enrollments table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Step 5: Create Results table
CREATE TABLE Results (
    result_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
desc results;
-- Insert Students
INSERT INTO Students VALUES
(1, 'Amit', 20, 'CSE'),
(2, 'Priya', 21, 'ECE'),
(3, 'Ravi', 22, 'MECH'),
(4, 'Anita', 20, 'CSE'),
(5, 'Karan', 21, 'EEE');

-- Insert Courses
INSERT INTO Courses VALUES
(101, 'Database Systems', 4),
(102, 'Data Structures', 3),
(103, 'Digital Electronics', 3),
(104, 'Thermodynamics', 4);

-- Insert Enrollments
INSERT INTO Enrollments VALUES
(1, 1, 101, 'Sem1'),
(2, 1, 102, 'Sem1'),
(3, 2, 101, 'Sem1'),
(4, 2, 103, 'Sem1'),
(5, 3, 104, 'Sem1'),
(6, 4, 102, 'Sem1'),
(7, 5, 103, 'Sem1');

-- Insert Results
INSERT INTO Results VALUES
(1, 1, 101, 85, 'A'),
(2, 1, 102, 75, 'B'),
(3, 2, 101, 90, 'A'),
(4, 2, 103, 65, 'C'),
(5, 3, 104, 55, 'D'),
(6, 4, 102, 95, 'A'),
(7, 5, 103, 40, 'F');
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Results;
-- 1. Get all students from CSE
SELECT * FROM Students WHERE department = 'CSE';

-- 2. List all courses sorted by credits (high to low)
SELECT * FROM Courses ORDER BY credits DESC;

-- 3. Students older than 20
SELECT * FROM Students WHERE age > 20;

-- 4. Students and their marks sorted by marks
SELECT s.name, r.marks 
FROM Students s 
JOIN Results r ON s.student_id = r.student_id
ORDER BY r.marks DESC;

-- 1. Students with their enrolled courses
SELECT s.name, c.course_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- 2. Students with marks & grade
SELECT s.name, c.course_name, r.marks, r.grade
FROM Students s
JOIN Results r ON s.student_id = r.student_id
JOIN Courses c ON r.course_id = c.course_id;

-- 3. Students who failed
SELECT s.name, r.marks, r.grade
FROM Students s
JOIN Results r ON s.student_id = r.student_id
WHERE r.grade = 'F';

-- 4. Courses with no enrollments
SELECT c.course_name
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.course_id IS NULL;

-- 1. Average marks per course
SELECT c.course_name, AVG(r.marks) AS avg_marks
FROM Results r
JOIN Courses c ON r.course_id = c.course_id
GROUP BY c.course_name;

-- 2. Count of students per department
SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department;

-- 3. Departments with average marks > 70
SELECT s.department, AVG(r.marks) AS avg_marks
FROM Students s
JOIN Results r ON s.student_id = r.student_id
GROUP BY s.department
HAVING AVG(r.marks) > 70;

-- 4. Top 3 scorers
SELECT s.name, r.marks
FROM Students s
JOIN Results r ON s.student_id = r.student_id
ORDER BY r.marks DESC
LIMIT 3;
-- Update marks and grade for a student
UPDATE Results
SET marks = 92, grade = 'A'
WHERE result_id = 5;
-- Delete a student
DELETE FROM Students
WHERE student_id = 5;

-- Also delete related records (cascade manually if no ON DELETE CASCADE is set)
DELETE FROM Enrollments WHERE student_id = 5;
DELETE FROM Results WHERE student_id = 5;
-- Add new column
ALTER TABLE Students
ADD email VARCHAR(50);

-- Drop column
ALTER TABLE Students
DROP COLUMN email;
-- Add NOT NULL to age
ALTER TABLE Students
MODIFY age INT NOT NULL;

-- Add UNIQUE constraint to course_name
ALTER TABLE Courses
ADD CONSTRAINT unique_course UNIQUE (course_name);

-- Drop UNIQUE constraint
ALTER TABLE Courses
DROP INDEX unique_course;
ALTER TABLE Results
ADD CONSTRAINT chk_marks CHECK (marks BETWEEN 0 AND 100);



