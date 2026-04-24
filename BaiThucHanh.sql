CREATE DATABASE dtb_ss4_bth;
USE dtb_ss4_bth;

-- 1. Student
CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Instructor (Giảng viên)
CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- 3. Course
CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- 4. Enrollment
CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,

    -- không cho đăng ký trùng
    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- 5. Result (Score)
CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),

    -- mỗi sinh viên chỉ có 1 kết quả / khóa
    UNIQUE (student_id, course_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
-- Student
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyen Van A','2005-01-01','a@gmail.com'),
('Tran Thi B','2004-02-02','b@gmail.com'),
('Le Van C','2005-03-03','c@gmail.com'),
('Pham Thi D','2003-04-04','d@gmail.com'),
('Hoang Van E','2004-05-05','e@gmail.com');

-- Instructor
INSERT INTO Instructor (full_name, email) VALUES
('Teacher 1','t1@gmail.com'),
('Teacher 2','t2@gmail.com'),
('Teacher 3','t3@gmail.com'),
('Teacher 4','t4@gmail.com'),
('Teacher 5','t5@gmail.com');

-- Course
INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('SQL','Hoc SQL co ban',20,1),
('Java','Lap trinh Java',25,2),
('HTML CSS','Thiet ke web',15,3),
('Python','Lap trinh Python',18,4),
('DSA','Cau truc du lieu',30,5);

-- Enrollment
INSERT INTO Enrollment (student_id, course_id, enroll_date) VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,1,'2026-01-03'),
(3,3,'2026-01-04'),
(4,4,'2026-01-05');

-- Result
INSERT INTO Result (student_id, course_id, mid_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,6.0,7.0),
(2,1,8.5,9.0),
(3,3,5.5,6.5),
(4,4,9.0,9.5);
-- cập nhật email sinh viên
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

-- cập nhật mô tả khóa học
UPDATE Course
SET description = 'SQL nang cao'
WHERE course_id = 1;

-- cập nhật điểm cuối kỳ
UPDATE Result
SET final_score = 9.5
WHERE student_id = 1 AND course_id = 1;
-- xóa đăng ký không hợp lệ
DELETE FROM Enrollment
WHERE enrollment_id = 5;

-- xóa kết quả tương ứng
DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;
-- danh sách sinh viên
SELECT * FROM Student;

-- danh sách giảng viên
SELECT * FROM Instructor;

-- danh sách khóa học
SELECT * FROM Course;

-- danh sách đăng ký
SELECT * FROM Enrollment;

-- kết quả học tập
SELECT * FROM Result;