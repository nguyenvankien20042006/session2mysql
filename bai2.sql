DROP DATABASE IF EXISTS school_db_2;
CREATE DATABASE school_db_2;
USE school_db_2;

CREATE TABLE Student (
    studentId INT AUTO_INCREMENT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subjectId INT AUTO_INCREMENT PRIMARY KEY,
    subjectName VARCHAR(100) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);
