CREATE DATABASE school_management;
USE school_management;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(15),
    address VARCHAR(100)
);

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    Sub VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(50),
    section VARCHAR(10)
);

CREATE TABLE subjects (
    sub_id INT PRIMARY KEY AUTO_INCREMENT,
    sub_name VARCHAR(50),
    teacher_id INT,
    FOREIGn KEY (teacher_id) REFERENCES teachers(teacher_id)
);


CREATE TABLE fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    stats VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students (first_name, last_name, gender, date_of_birth, phone, address)
VALUES 
('Akash', 'Patel', 'Male', '2005-05-10', '9876543210', 'Hyderabad'),
('Ravi', 'Kumar', 'Male', '2006-03-15', '9123456780', 'Warangal');

INSERT INTO teachers (first_name, last_name, sub, phone, email)
VALUES
('Sita', 'Reddy', 'Maths', '9000000001', 'sita@gmail.com'),
('Raj', 'Sharma', 'Science', '9000000002', 'raj@gmail.com');

INSERT INTO classes (class_name, section)
VALUES
('10th', 'A'),
('9th', 'B');

INSERT INTO subjects (sub_name, class_id, teacher_id)
VALUES ('Mathematics', 1, 1);

INSERT INTO subjects (sub_name, class_id, teacher_id)
VALUES ('Science', 1, 2);

INSERT INTO subjects (sub_name, class_id, teacher_id)
VALUES ('English', 2, 3);

INSERT INTO subjects (sub_name, class_id, teacher_id)
VALUES ('Social', 2, 2);

INSERT INTO fees (student_id, amount, payment_date, status)
VALUES 
(1, 20000.00, '2026-01-05', 'Paid'),
(2, 20000.00, '2026-01-10', 'Paid'),
(3, 20000.00, '2026-01-15', 'Pending'),
(4, 20000.00, '2026-01-20', 'Paid'),
(5, 20000.00, '2026-01-25', 'Pending');




SELECT * FROM students;

SELECT s.first_name, f.amount, f.stats
FROM students s
JOIN fees f ON s.student_id = f.student_id;


DELETE FROM students
WHERE student_id = 2;








