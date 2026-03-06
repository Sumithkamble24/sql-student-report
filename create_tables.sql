CREATE TABLE Departments (
    DeptID INT IDENTITY(1,1) PRIMARY KEY,
    DeptName NVARCHAR(50)
);

CREATE TABLE Students (
    RollNo INT PRIMARY KEY,
    StudentName NVARCHAR(50),
    Gender NVARCHAR(10),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Subjects (
    SubjectID INT IDENTITY(1,1) PRIMARY KEY,
    SubjectName NVARCHAR(50),
    Semester INT
);

CREATE TABLE Marks (
    MarkID INT IDENTITY(1,1) PRIMARY KEY,
    RollNo INT,
    SubjectID INT,
    Marks INT,
    FOREIGN KEY (RollNo) REFERENCES Students(RollNo),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);