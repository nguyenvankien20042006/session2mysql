DROP DATABASE IF EXISTS school_db_3;
CREATE DATABASE school_db_3;
USE school_db_3;
CREATE TABLE Enrollment (
    studentId INT NOT NULL,
    subjectId INT NOT NULL,
    enrollmentDate DATE NOT NULL,
    PRIMARY KEY (studentId, subjectId),
    FOREIGN KEY (studentId)
        REFERENCES Student(studentId),
    FOREIGN KEY (subjectId)
        REFERENCES Subject(subjectId)
);
