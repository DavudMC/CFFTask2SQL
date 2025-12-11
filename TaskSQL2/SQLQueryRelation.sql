
CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Faculties (
    FacultyID INT PRIMARY KEY Identity,
    FacultyName VARCHAR(100) NOT NULL,
    DeanName VARCHAR(100)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY Identity,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    FacultyID INT,
    EnrollmentYear INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY Identity,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT,
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES Faculties(FacultyID)
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY Identity,
    StudentID INT,
    CourseID INT,
    Grade DECIMAL(4,2),
    Semester VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Faculties (FacultyName, DeanName) VALUES
('Kompüter Elml?ri', 'Dr. Elvin M?mm?dov'),
('Riyaziyyat', 'Prof. Sevinc ?liyeva'),
('Fizika', 'Dr. Kamran Rüst?mov'),
('Kimya', 'Prof. Leyla Quliyeva');

INSERT INTO Students (FirstName, LastName, FacultyID, EnrollmentYear) VALUES
('Ali', 'Hüseynov', 1, 2021),
('Nigar', 'S?f?rova', 2, 2020),
('Kamran', '?liyev', 3, 2019),
('Aysel', 'M?mm?dova', 1, 2022),
('Murad', 'Qas?mov', 4, 2021),
('Elvin', 'Hac?yev', NULL, 2023);   

INSERT INTO Courses (CourseName, Credits, FacultyID) VALUES
('Programming 101', 6, 1),
('Linear Algebra', 5, 2),
('Quantum Mechanics', 5, 3),
('Organic Chemistry', 4, 4),
('Data Structures', 6, 1);

INSERT INTO Grades (StudentID, CourseID, Grade, Semester) VALUES
(1, 1, 92.50, 'Fall 2021'),
(1, 5, 88.00, 'Spring 2022'),
(2, 2, 79.25, 'Fall 2020'),
(3, 3, 85.00, 'Spring 2021'),
(4, 1, 90.00, 'Fall 2022'),
(5, 4, 74.50, 'Fall 2021'),
(5, 2, 80.00, 'Spring 2022');

Select s.FirstName + ' '+ s.LastName as FullName,c.CourseName,g.Grade from Students s
Join Grades g on s.StudentID=g.StudentID
Join Courses c on c.CourseID=g.CourseID
where g.Grade > 80
order by g.Grade desc

Select * FROM Students
WHERE EnrollmentYear = 2022
  AND FacultyID = 1;

Select s.FirstName,s.LastName,c.CourseName,g.Grade,f.FacultyName
From Students s
JOIN Grades g On s.StudentID = g.StudentID
JOIN Courses c On g.CourseID = c.CourseID
JOIN Faculties f On s.FacultyID = f.FacultyID;

SELECT s.FirstName,s.LastName,f.FacultyName,c.CourseName,
g.Grade
From Students s
LEFT JOIN Faculties f ON s.FacultyID = f.FacultyID
LEFT JOIN Grades g ON s.StudentID = g.StudentID
LEFT JOIN Courses c ON g.CourseID = c.CourseID;

Select c.CourseName,s.FirstName,s.LastName,g.Grade
From Courses c
left join Grades g on c.CourseID = g.CourseID
left join Students s on g.StudentID = s.StudentID;