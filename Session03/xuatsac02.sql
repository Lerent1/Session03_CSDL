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

CREATE TABLE Score (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    mid_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,

    CHECK (mid_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10),

    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Student VALUES
('S01', 'Nguyen Tuan Minh', '2006-07-16', 'minh@gmail.com'),
('S02', 'Tran Thi B', '2004-08-20', 'tranthib@gmail.com');

INSERT INTO Subjects VALUES
('MH01', 'Toan', 3),
('MH02', 'Ly', 2),
('MH03', 'Hoa', 3);

INSERT INTO Enrollment VALUES
('S01', 'MH01', '2025-01-10'),
('S01', 'MH02', '2025-01-10'),
('S02', 'MH01', '2025-01-11'),
('S02', 'MH03', '2025-01-11');

INSERT INTO Score VALUES
('S01', 'MH01', 7.5, 8.5),
('S01', 'MH02', 8.0, 9.0),
('S02', 'MH01', 8.0, 9.0),
('S02', 'MH03', 7.0, 8.0);

UPDATE Score SET final_score = 8.0 WHERE student_id = 'S02' AND subject_id = 'MH01';

INSERT INTO Student VALUES ('S03', 'Le Van C', '2003-11-15', 'levanc@gmail.com');
INSERT INTO Enrollment VALUES
('S03', 'MH01', '2025-01-15'),
('S03', 'MH02', '2025-01-15');

INSERT INTO Score VALUES
('S03', 'MH01', 7.0, 8.0),
('S03', 'MH02', 6.5, 7.5);

UPDATE Score SET final_score = 8.5 WHERE student_id = 'S03' AND subject_id = 'MH02';

DELETE FROM Enrollment WHERE student_id = 'S03' AND subject_id = 'MH01';
SELECT * FROM Score;
