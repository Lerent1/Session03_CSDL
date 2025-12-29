DROP database gioi01;
CREATE database gioi01;
USE gioi01;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Subjects (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL CHECK (credit > 0)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Student VALUES
('S01', 'Nguyen Van A', '2003-05-10', 'a@gmail.com'),
('S02', 'Tran Thi B', '2004-08-20', 'b@gmail.com');

INSERT INTO Subjects VALUES
('MH01', 'Toan', 3),
('MH02', 'Ly', 2),
('MH03', 'Hoa', 3);

INSERT INTO Enrollment VALUES
('S01', 'MH01', '2025-01-10'),
('S01', 'MH02', '2025-01-10'),
('S02', 'MH01', '2025-01-11'),
('S02', 'MH03', '2025-01-11');

SELECT * FROM Enrollment;
SELECT * FROM Enrollment WHERE student_id = 'S01';
