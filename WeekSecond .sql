CREATE DATABASE college_db;
USE college_db;
-- Question Number 1 and 2
CREATE TABLE Departments(
    Department_id INT PRIMARY KEY,
    Department_name VARCHAR(90) NOT NULL);

CREATE TABLE Students(
    student_id INT PRIMARY KEY,
    Name VARCHAR(80) NOT NULL,
    Email VARCHAR(90) UNIQUE NOT NULL,   -- Email must be unique
    Gender ENUM('Male','Female','Others'),
    Date_Of_Birth DATE,
    Department_id INT,FOREIGN KEY(Department_id)REFERENCES Departments(Department_id));

CREATE TABLE Courses(
    Course_id VARCHAR(90) PRIMARY KEY,
    Course_name VARCHAR(110) NOT NULL,
    Department_id INT,
    Credits INT NOT NULL CHECK(Credits > 0) -- Credits must be greater than 0
);

CREATE TABLE Enrollments(
    Enrollment_id INT PRIMARY KEY,
    student_id INT,
    Course_id VARCHAR(90),
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(Course_id) REFERENCES Courses(Course_id),
    UNIQUE(student_id, Course_id) -- prevent duplicate enrollment
);

CREATE TABLE Marks(
    Mark_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    Course_id VARCHAR(90) NOT NULL,
    Marks_obtained INT CHECK(Marks_obtained BETWEEN 0 AND 100), -- Marks constraint
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(Course_id) REFERENCES Courses(Course_id));
    
    

