CREATE TABLE Students(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE
);

CREATE TABLE Courses(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL
);

CREATE TABLE StudentCourses(
    StudentId INTEGER,
    CourseId INTEGER,
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (CourseId) REFERENCES Courses(Id)
);

CREATE TABLE Grades(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    StudentId INTEGER,
    CourseId INTEGER,
    Score INTEGER CHECK (Score >= 0 AND Score <= 100),
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (CourseId) REFERENCES Courses(Id)
);

INSERT INTO Students (Name, Email) VALUES ('Ali', 'Ali123@hotmail.com');
INSERT INTO Students (Name, Email) VALUES ('Ahmet', 'Ahmet123@hotmail.com');
INSERT INTO Students (Name, Email) VALUES ('Veli', 'Veli123@hotmail.com');

INSERT INTO Courses (Name) VALUES ('Kimya');
INSERT INTO Courses (Name) VALUES ('Matematik');
INSERT INTO Courses (Name) VALUES ('Fizik');

INSERT INTO StudentCourses (StudentId, CourseId) VALUES (1, 2);
INSERT INTO StudentCourses (StudentId, CourseId) VALUES (1, 3);
INSERT INTO StudentCourses (StudentId, CourseId) VALUES (2, 1);
INSERT INTO StudentCourses (StudentId, CourseId) VALUES (3, 1);
INSERT INTO StudentCourses (StudentId, CourseId) VALUES (3, 2);
INSERT INTO StudentCourses (StudentId, CourseId) VALUES (3, 3);

INSERT INTO Grades (StudentId, CourseId, Score) VALUES (1, 2, 100);
INSERT INTO Grades (StudentId, CourseId, Score) VALUES (1, 3, 10);
INSERT INTO Grades (StudentId, CourseId, Score) VALUES (2, 1, 90);
INSERT INTO Grades (StudentId, CourseId, Score) VALUES (3, 1, 80);
INSERT INTO Grades (StudentId, CourseId, Score) VALUES (3, 2, 50);
INSERT INTO Grades (StudentId, CourseId, Score) VALUES (3, 3, 40);

SELECT Name FROM Students;

SELECT * FROM Grades WHERE Score > 70;

SELECT * FROM Grades ORDER BY Score DESC;

SELECT DISTINCT CourseId FROM Grades;

UPDATE Students SET Email = 'ali.new@hotmail.com' WHERE Id=1;

DELETE FROM Grades WHERE Score < 20;

SELECT AVG(Score) FROM Grades;

SELECT COUNT(*) FROM Grades;

SELECT SUM(Score) FROM Grades;

SELECT MIN(Score) FROM Grades;

SELECT MAX(Score) FROM Grades;

SELECT CourseId, AVG(Score) FROM Grades GROUP BY CourseId;

SELECT CourseId, AVG(Score) FROM Grades GROUP BY CourseId HAVING AVG(Score) > 70;

INSERT INTO Students (Name, Email) VALUES ('Zeynep', 'zeynep@hotmail.com');

SELECT Students.Name, Grades.Score
FROM Students
INNER JOIN Grades ON Students.Id = Grades.StudentId;

SELECT Students.Name, Grades.Score 
FROM Students 
LEFT JOIN Grades ON Students.Id = Grades.StudentId;

SELECT * FROM Grades
WHERE Score > (SELECT AVG(Score) FROM Grades);

SELECT Students.Name, AVG(Grades.Score)
FROM Students
JOIN Grades ON Students.Id = Grades.StudentId
GROUP BY Students.Id;

SELECT Students.Name, AVG(Grades.Score)
FROM Students
JOIN Grades ON Students.Id = Grades.StudentId
GROUP BY Students.Id
HAVING AVG(Grades.Score) > 70;

SELECT Students.Name, AVG(Grades.Score)
FROM Students
JOIN Grades ON Students.Id = Grades.StudentId
GROUP BY Students.Id
ORDER BY AVG(Grades.Score) DESC
LIMIT 2;

SELECT Students.Name
FROM Students
LEFT JOIN StudentCourses ON Students.Id = StudentCourses.StudentId
WHERE StudentCourses.StudentId IS NULL;
