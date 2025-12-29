DROP database gioi01;
CREATE database gioi01;
USE gioi01;

CREATE TABLE Subjects (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL CHECK (credit > 0)
);

INSERT INTO Subjects VALUES
('MH01', 'Lap trinh web', 3),
('MH02', 'Lap trinh C', 4),
('MH03', 'Lap trinh huong doi tuong', 3);

UPDATE Subjects SET credit = 5 WHERE subject_id = 'MH02';
UPDATE Subjects SET subject_name = 'Cau truc du lieu' WHERE subject_id = 'MH01';

SELECT * FROM Subjects;