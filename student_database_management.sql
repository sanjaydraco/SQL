-- Student Database Management System
-- Beginner SQL project
-- Compatible with SQLite

-- 1. Create a table to store student details
CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    year_of_study INTEGER
);

-- 2. Create a table to store subject marks
CREATE TABLE IF NOT EXISTS marks (
    mark_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    subject TEXT NOT NULL,
    score INTEGER NOT NULL CHECK (score BETWEEN 0 AND 100),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- 3. Insert sample student records
INSERT INTO students (student_id, student_name, department, year_of_study)
VALUES
    (1, 'Arun', 'Mechatronics', 4),
    (2, 'Priya', 'Computer Science', 3),
    (3, 'Kavin', 'Electronics', 4);

-- 4. Insert sample marks
INSERT INTO marks (mark_id, student_id, subject, score)
VALUES
    (1, 1, 'Python', 85),
    (2, 1, 'Mathematics', 78),
    (3, 1, 'Database Systems', 90),
    (4, 2, 'Python', 92),
    (5, 2, 'Mathematics', 88),
    (6, 2, 'Database Systems', 81),
    (7, 3, 'Python', 67),
    (8, 3, 'Mathematics', 73),
    (9, 3, 'Database Systems', 70);

-- 5. Display all students
SELECT * FROM students;

-- 6. Display each student's marks
SELECT
    students.student_name,
    marks.subject,
    marks.score
FROM students
INNER JOIN marks
    ON students.student_id = marks.student_id
ORDER BY students.student_name, marks.subject;

-- 7. Calculate total and average marks for each student
SELECT
    students.student_name,
    SUM(marks.score) AS total_marks,
    ROUND(AVG(marks.score), 2) AS average_marks
FROM students
INNER JOIN marks
    ON students.student_id = marks.student_id
GROUP BY students.student_id, students.student_name;

-- 8. Find students whose average mark is 80 or above
SELECT
    students.student_name,
    ROUND(AVG(marks.score), 2) AS average_marks
FROM students
INNER JOIN marks
    ON students.student_id = marks.student_id
GROUP BY students.student_id, students.student_name
HAVING AVG(marks.score) >= 80;

-- 9. Find the highest mark in each subject
SELECT
    subject,
    MAX(score) AS highest_mark
FROM marks
GROUP BY subject;

-- 10. Update a student's department
UPDATE students
SET department = 'Mechatronics Engineering'
WHERE student_id = 1;

-- 11. Verify the update
SELECT * FROM students WHERE student_id = 1;
