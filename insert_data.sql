INSERT INTO Departments (DeptName)
SELECT DISTINCT Department
FROM student_data;

INSERT INTO Students (RollNo, StudentName, Gender, DeptID)
SELECT DISTINCT 
    s.Roll_No,
    s.Student_Name,
    s.Gender,
    d.DeptID
FROM student_data s
JOIN Departments d
ON s.Department = d.DeptName;

INSERT INTO Subjects (SubjectName, Semester)
SELECT DISTINCT Subject, Semester
FROM student_data;

INSERT INTO Marks (RollNo, SubjectID, Marks)
SELECT 
    s.Roll_No,
    sub.SubjectID,
    s.Marks
FROM student_data s
JOIN Subjects sub
ON s.Subject = sub.SubjectName 
AND s.Semester = sub.Semester;