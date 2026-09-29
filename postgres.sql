CREATE TABLE Students(
    Id SERIAL PRIMARY KEY,
    Name TEXT NOT NULL,
    Email TEXT NOT NULL UNIQUE
);

CREATE TABLE Courses(
    Id SERIAL PRIMARY KEY,
    Name TEXT NOT NULL
);

CREATE TABLE StudentCourses(
    StudentId INTEGER,
    CourseId INTEGER,
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (CourseId) REFERENCES Courses(Id)
);

CREATE TABLE Grades(
    Id SERIAL PRIMARY KEY,
    StudentId INTEGER,
    CourseId INTEGER,
    Score INTEGER CHECK (Score >= 0 AND Score <= 100),
    FOREIGN KEY (StudentId) REFERENCES Students(Id),
    FOREIGN KEY (CourseId) REFERENCES Courses(Id)
);