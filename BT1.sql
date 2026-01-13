CREATE DATABASE OnlineStudentLearning;
USE OnlineStudentLearning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    short_desc VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0)
);

CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(4,1) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,1) CHECK (final_score >= 0 AND final_score <= 10),
    UNIQUE(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(course_id) REFERENCES Course(course_id)
);

INSERT INTO Student(full_name, dob, email) VALUES
('Nguyen Van A', '2002-01-10', 'a@example.com'),
('Tran Thi B', '2001-02-12', 'b@example.com'),
('Le Van C', '2003-03-20', 'c@example.com'),
('Pham Thi D', '2002-04-15', 'd@example.com'),
('Do Van E', '2001-05-18', 'e@example.com');

INSERT INTO Course(course_name, short_desc, total_sessions) VALUES
('Lập trình C++', 'Học C++ cơ bản đến nâng cao', 20),
('Cơ sở dữ liệu', 'Khái niệm và SQL', 25),
('Lập trình Web', 'HTML CSS JS', 30),
('Phân tích hệ thống', 'Phân tích yêu cầu', 15),
('Java OOP', 'Lập trình hướng đối tượng với Java', 28);

INSERT INTO Instructor(full_name, email) VALUES
('Thay Nguyen', 'nguyen@school.com'),
('Co Tran', 'tran@school.com'),
('Thay Le', 'le@school.com'),
('Co Pham', 'pham@school.com'),
('Thay Do', 'do@school.com');

INSERT INTO Enrollment(student_id, course_id, enroll_date) VALUES
(1, 1, '2025-01-05'),
(1, 2, '2025-01-10'),
(2, 1, '2025-01-06'),
(3, 3, '2025-01-07'),
(4, 4, '2025-01-08'),
(5, 5, '2025-01-09');

INSERT INTO Result(student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 8.5),
(3, 3, 9.0, 9.5),
(4, 4, 7.0, 8.0);

UPDATE Student
SET email = 'a_new@example.com'
WHERE student_id = 1;

UPDATE Course
SET short_desc = 'Cập nhật mô tả khóa học Cơ sở dữ liệu'
WHERE course_id = 2;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 5;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 5;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT e.enrollment_id, s.full_name, c.course_name, e.enroll_date
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id;

SELECT r.result_id, s.full_name, c.course_name, r.midterm_score, r.final_score
FROM Result r
JOIN Student s ON r.student_id = s.student_id
JOIN Course c ON r.course_id = c.course_id;
