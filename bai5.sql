DROP DATABASE IF EXISTS school_db_5;
CREATE DATABASE school_db_5;
USE school_db_5;
CREATE TABLE Score (
    studentId INT NOT NULL,
    subjectId INT NOT NULL,
    processScore DECIMAL(4,2) NOT NULL CHECK (processScore >= 0 AND processScore <= 10),
    finalScore DECIMAL(4,2) NOT NULL CHECK (finalScore >= 0 AND finalScore <= 10),
    PRIMARY KEY (studentId, subjectId),
    FOREIGN KEY (studentId)
        REFERENCES Student(studentId),
    FOREIGN KEY (subjectId)
        REFERENCES Subject(subjectId)
);
