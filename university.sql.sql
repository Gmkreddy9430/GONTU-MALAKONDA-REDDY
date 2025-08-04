show tables;
CREATE DATABASE IF NOT EXISTS university;
USE university;

CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT,
    enrollment_date DATE
);

CREATE TABLE IF NOT EXISTS professors (
    professor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT,
    department VARCHAR(50),
    professor_id INT,
    FOREIGN KEY (professor_id) REFERENCES professors(professor_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO students (name, email, phone, address, enrollment_date) VALUES
('Lakshmi', 'lakshmi@student.edu', '9876543210', '123 Main St, Hyderabad', '2023-08-01'),
('Prasanna', 'prasanna@student.edu', '8647663762', '135 Market Road, Vijayawada', '2022-07-15'),
('Priya', 'priya@student.edu', '9452397474', '165 Police Station Road, Guntur', '2024-01-10'),
('Malakonda Reddy', 'malakonda@student.edu', '9988776655', '202 RTC Colony, Ongole', '2024-06-25');

INSERT INTO professors (name, department, email, phone) VALUES
('Dr. Ramesh', 'Computer Science', 'ramesh@university.edu', '9012345678'),
('Dr. Sita', 'Mathematics', 'sita@university.edu', '9123456789');

INSERT INTO courses (course_name, credits, department, professor_id) VALUES
('Data Structures', 4, 'Computer Science', 1),
('Calculus I', 3, 'Mathematics', 2),
('Database Systems', 4, 'Computer Science', 1);

INSERT INTO enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2024-08-01', 'A'),
(2, 2, '2024-08-01', 'B+'),
(3, 3, '2024-08-01', 'A-'),
(1, 2, '2024-08-01', 'B'),
(4, 3, '2024-08-01', 'A');  
SHOW TABLES;
SELECT * FROM students;
SELECT * FROM enrollments;

