DROP DATABASE IF EXISTS school_db;
CREATE DATABASE school_db;
USE school_db;

CREATE TABLE Class (
    classId INT AUTO_INCREMENT PRIMARY KEY,
    className VARCHAR(100) NOT NULL,
    schoolYear VARCHAR(20) NOT NULL
);

CREATE TABLE Student (
    studentId INT AUTO_INCREMENT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL,
    dateOfBirth DATE NOT NULL,
    classId INT NOT NULL,
    CONSTRAINT fk_student_class
        FOREIGN KEY (classId)
        REFERENCES Class(classId)
);