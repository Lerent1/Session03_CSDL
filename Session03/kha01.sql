CREATE database kha01;
USE kha01;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student VALUES
('SV01', 'Nguyen Van A', '2003-05-12', 'nguyenvanA@gmail.com'),
('SV02', 'Tran Thi B', '2002-11-20', 'tranthiB@gmail.com'),
('SV03', 'Le Minh C', '2003-08-03', 'leminhC@gmail.com');

SELECT * FROM Student;
SELECT student_id, fullname FROM Student;