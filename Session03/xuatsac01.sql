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
('S01', 'Nguyen Van A', '2003-05-10', 'nguyenvana@gmail.com'),
('S02', 'Tran Thi B', '2004-08-20', 'tranthib@gmail.com');

INSERT INTO Subjects VALUES
('MH01', 'Toan', 3),
('MH02', 'Ly', 2),
('MH03', 'Hoa', 3);

INSERT INTO Score VALUES
('S01', 'MH01', 7.5, 8.5),
('S01', 'MH02', 6.0, 6.0),
('S02', 'MH01', 8.0, 9.0),
('S02', 'MH03', 7.0, 8.0);

UPDATE Score SET final_score = 8.0 WHERE student_id = 'S02' AND subject_id = 'MH01';
SELECT * FROM Score;
SELECT * FROM Score WHERE final_score >= 8;
