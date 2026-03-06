CREATE PROCEDURE GetStudentReport
AS
BEGIN
SELECT 
s.RollNo,
s.StudentName,
d.DeptName AS Department,
COUNT(m.SubjectID) AS TotalSubjects,
SUM(m.Marks) AS TotalMarks,
AVG(m.Marks) AS AverageMarks,
MAX(m.Marks) AS HighestMarks,
MIN(m.Marks) AS LowestMarks
FROM Students s
JOIN Departments d ON s.DeptID = d.DeptID
JOIN Marks m ON s.RollNo = m.RollNo
GROUP BY s.RollNo, s.StudentName, d.DeptName
END;