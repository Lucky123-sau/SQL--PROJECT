CREATE DATABASE COLLEGE_DB

USE COLLEGE_DB

CREATE TABLE STUDENT
(
   StudentID INT PRIMARY KEY,
   RollNo VARCHAR(20) UNIQUE NOT NULL,
   FirstName VARCHAR(50) NOT NULL,
   LastName VARCHAR(50) NOT NULL,
   Gender VARCHAR(10),
   DOB DATE,
   Email VARCHAR(100) UNIQUE,
   Phone VARCHAR(15),
   City VARCHAR(50),
   AdmissionDate Date NOT NULL,
   Status VARCHAR(20) DEFAULT 'ACTIVE',
   MentorStudentId INT NULL
);

ALTER TABLE STUDENT
ADD CONSTRAINT FK_Student_Mentor
FOREIGN KEY (MentorStudentID)
REFERENCES Student(StudentID);

INSERT INTO STUDENT
(StudentID, RollNo, FirstName, LastName, Gender, DOB, Email, Phone, City, AdmissionDate, Status, MentorStudentID)
VALUES
(1,'BCA001','Rahul','Kumar','Male','2004-02-10','rahul@gmail.com','9876543210','Patna','2025-07-10','Active',NULL),

(2,'BCA002','Amit','Singh','Male','2003-05-18','amit@gmail.com','9876543211','Gaya','2025-07-10','Active',1),

(3,'BCA003','Priya','Sharma','Female','2004-09-22','priya@gmail.com','9876543212','Lucknow','2025-07-11','Active',1),

(4,'BCA004','Neha','Verma','Female','2005-01-15','neha@gmail.com','9876543213','Ranchi','2025-07-12','Active',2),

(5,'BCA005','Rohan','Gupta','Male','2004-12-01','rohan@gmail.com','9876543214','Ara','2025-07-12','Inactive',NULL),

(6, 'BCA006', 'Saurabh', 'Shrivastava', 'Male', '2005-02-10', 'saurabh.101@gmail.com', '9876543210', 'Patna', '2025-07-01', 'Active', NULL),

(7, 'BCA007', 'Rahul', 'Kumar', 'Male', '2004-09-15', 'rahul.102@gmail.com', '9876543211', 'Gaya', '2025-07-01', 'Active', 1),

(8, 'BCA008', 'Priya', 'Singh', 'Female', '2005-01-20', 'priya.103@gmail.com', '9876543212', 'Muzaffarpur', '2025-07-01', 'Active', 1),

(9, 'BCA009', 'Amit', 'Verma', 'Male', '2004-11-30', 'amit.104@gmail.com', '9876543213', 'Bhagalpur', '2025-07-01', 'Active', 2),

(10, 'BCA0010', 'Neha', 'Sharma', 'Female', '2005-03-18', 'neha.105@gmail.com', '9876543214', 'Darbhanga', '2025-07-01', 'Active', 3);

Select * from STUDENT;

CREATE TABLE Course
(
    CourseID INT PRIMARY KEY,
    CourseCode VARCHAR(20) UNIQUE NOT NULL,
    CourseName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    DurationMonths INT NOT NULL,
    CourseFee DECIMAL(10,2) NOT NULL,
    PrerequisiteCourseID INT NULL,
    IsActive BIT DEFAULT 1
);

ALTER TABLE Course
ADD CONSTRAINT FK_Course_Prerequisite
FOREIGN KEY (PrerequisiteCourseID)
REFERENCES Course(CourseID);

INSERT INTO Course
(CourseID,CourseCode,CourseName,Department,DurationMonths,CourseFee,PrerequisiteCourseID,IsActive)
VALUES

(101,'BCA101','Programming in C','Computer Science',6,25000,NULL,1),

(102,'BCA102','DBMS','Computer Science',6,30000,101,1),

(103,'BCA103','Data Structure','Computer Science',6,35000,102,1),

(104,'MBA101','Business Management','Management',12,45000,NULL,1),

(105,'ENG101','English Communication','Arts',6,15000,NULL,1),

(106,'BCA104','Operating System','Computer Science',6,32000,103,1),

(107,'BCA105','Computer Networks','Computer Science',6,34000,103,1),

(108,'BCA106','Software Engineering','Computer Science',6,36000,102,1),

(109,'MCA101','Java Programming','Computer Science',12,50000,103,1),

(110,'BBA101','Financial Accounting','Management',6,28000,NULL,1);

SELECT * FROM Course;

CREATE TABLE Enrollment
(
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    Semester INT NOT NULL,
    AcademicYear VARCHAR(9) NOT NULL,
    EnrollmentStatus VARCHAR(20) DEFAULT 'Enrolled'
);

ALTER TABLE Enrollment
ADD CONSTRAINT FK_Enrollment_Student
FOREIGN KEY (StudentID)
REFERENCES Student(StudentID);

ALTER TABLE Enrollment
ADD CONSTRAINT FK_Enrollment_Course
FOREIGN KEY (CourseID)
REFERENCES Course(CourseID);

INSERT INTO Enrollment
(EnrollmentID,StudentID,CourseID,EnrollmentDate,Semester,AcademicYear,EnrollmentStatus)
VALUES

(1,1,101,'2025-07-15',1,'2025-2026','Enrolled'),

(2,2,102,'2025-07-16',1,'2025-2026','Enrolled'),

(3,3,103,'2025-07-16',1,'2025-2026','Enrolled'),

(4,4,104,'2025-07-17',1,'2025-2026','Completed'),

(5,5,105,'2025-07-18',1,'2025-2026','Enrolled'),

(6,1,106,'2025-07-19',2,'2025-2026','Enrolled'),

(7,2,107,'2025-07-20',2,'2025-2026','Completed'),

(8,3,108,'2025-07-21',2,'2025-2026','Enrolled'),

(9,4,109,'2025-07-22',2,'2025-2026','Dropped'),

(10,5,110,'2025-09-30',2,'2025-2026','Completed');

select * from Enrollment;

CREATE TABLE Fee
(
    FeeID INT PRIMARY KEY,
    EnrollmentID INT NOT NULL,
    FeeType VARCHAR(30) NOT NULL,
    AmountDue DECIMAL(10,2) NOT NULL,
    DiscountAmount DECIMAL(10,2) DEFAULT 0,
    AmountPaid DECIMAL(10,2) DEFAULT 0,
    DueDate DATE NOT NULL,
    PaymentDate DATE NULL,
    PaymentMode VARCHAR(20),
    PaymentStatus VARCHAR(20) DEFAULT 'Pending',
    ReceiptNo VARCHAR(30) UNIQUE 
);

INSERT INTO Fee
(FeeID,EnrollmentID,FeeType,AmountDue,DiscountAmount,AmountPaid,DueDate,PaymentDate,PaymentMode,PaymentStatus,ReceiptNo)
VALUES

(1,1,'Tuition',25000,1000,10000,'2025-08-01','2025-07-25','UPI','Partial','RC001'),

(2,2,'Tuition',30000,0,30000,'2025-08-01','2025-07-20','Cash','Paid','RC002'),

(3,3,'Tuition',35000,5000,0,'2025-08-01',NULL,NULL,'Pending','RC003'),

(4,4,'Tuition',45000,0,45000,'2025-08-01','2025-07-22','Card','Paid','RC004'),

(5,5,'Tuition',15000,1000,14000,'2025-08-05','2025-08-03','UPI','Paid','RC005'),

(6,6,'Tuition',32000,2000,15000,'2025-08-10','2025-08-08','NetBanking','Partial','RC006'),

(7,7,'Tuition',34000,0,0,'2025-08-12',NULL,NULL,'Pending','RC007'),

(8,8,'Tuition',36000,3000,33000,'2025-08-15','2025-08-14','Card','Paid','RC008'),

(9,9,'Tuition',50000,5000,20000,'2025-08-20','2025-08-18','Cash','Partial','RC009'),

(10,10,'Tuition',25000,0,25000,'2025-08-25','2025-08-20','UPI','Paid','RC010');

ALTER TABLE Fee
ADD CONSTRAINT FK_Fee_Enrollment
FOREIGN KEY (EnrollmentID)
REFERENCES Enrollment(EnrollmentID);

Select * From Fee

--Q1 Display all columns and all rows from the Student table.--
SELECT * FROM STUDENT;

--Q2 Display StudentID, RollNo, FirstName, LastName, City, and Status for all STUDENT--
SELECT StudentID, RollNo, FirstName, LastName, City, Status
FROM STUDENT;

--Q3 Display only Active students from the STUDENT table. Sort the result by LastName and then FirstName using ORDER BY.
SELECT *
FROM STUDENT
WHERE Status='Active'
ORDER BY LastName, FirstName;

--Q4 Display students admitted after 1 July 2025. Show the newest admissions first using ORDER BY AdmissionDate DESC.
SELECT *
FROM STUDENT
WHERE AdmissionDate>'2025-07-01'
ORDER BY AdmissionDate DESC;

--Q5 Display the distinct City values available in the Student table in ascending order
SELECT DISTINCT City
FROM STUDENT
ORDER BY City;

--Q6 Count the total number of students in the Student table
SELECT COUNT(*) AS TotalStudents
FROM STUDENT;

--Q7 Count the number of students for each Status using GROUP BY. Display the status with the highest count first
SELECT Status, COUNT(*) AS Total
FROM STUDENT
GROUP BY Status
ORDER BY Total DESC;

--Q8 Count the number of students from each City using GROUP BY. Show only those cities having more than three students USING HAVING
SELECT City, COUNT(*) AS TotalStudents
FROM STUDENT
GROUP BY City
HAVING COUNT(*)>3;

--Q9 Display CourseCode, CourseName, Department, DurationMonths, CourseFee, and IsActive from the Course table.
SELECT CourseCode, CourseName, Department,
DurationMonths, CourseFee, IsActive
FROM Course;

--Q10 Display all active courses from the Computer Science department. Sort them alphabetically by CourseName.
SELECT *
FROM Course
WHERE Department='Computer Science'
AND IsActive=1
ORDER BY CourseName;

--Q11 Display courses whose CourseFee is between 20000 and 60000. Sort the result by CourseFee in descending order.
SELECT *
FROM Course
WHERE CourseFee BETWEEN 20000 AND 60000
ORDER BY CourseFee DESC;

--Q12 Display the five courses with the highest CourseFee. If two courses have the same fee, sort them by CourseName.
SELECT TOP 5 *
FROM Course
ORDER BY CourseFee DESC, CourseName;

--Q13 Find the minimum, maximum, and average CourseFee from the Course table.
SELECT
MIN(CourseFee) AS MinimumFee,
MAX(CourseFee) AS MaximumFee,
AVG(CourseFee) AS AverageFee
FROM Course;

--Q14 Find the average CourseFee for each Department using GROUP BY. Display departments in descending order of AVERAGE FEE
SELECT Department,
AVG(CourseFee) AS AverageFee
FROM Course
GROUP BY Department
ORDER BY AverageFee DESC;

--Q15 Count the number of active courses in each Department. Show only departments having at least two active courses using HAVING
SELECT Department,
COUNT(*) AS ActiveCourses
FROM Course
WHERE IsActive=1
GROUP BY Department
HAVING COUNT(*)>=2;

--Q16 Find courses whose CourseFee is greater than the average CourseFee of all courses. Use a subquery, but do not use a JOIN
SELECT *
FROM Course
WHERE CourseFee>
(
SELECT AVG(CourseFee)
FROM Course
);

--Q17 Display FeeID, EnrollmentID, FeeType, AmountDue, DiscountAmount, AmountPaid, DueDate, and PaymentStatus from the Fee table
SELECT FeeID, EnrollmentID, FeeType,
AmountDue, DiscountAmount,
AmountPaid, DueDate, PaymentStatus
FROM Fee;

--Q18 Display FeeID, AmountDue, DiscountAmount, AmountPaid, calculated PayableAmount, and calculated PendingAmount for every fee record.
SELECT
FeeID,
AmountDue,
DiscountAmount,
AmountPaid,
(AmountDue-DiscountAmount) AS PayableAmount,
(AmountDue-DiscountAmount-AmountPaid) AS PendingAmount
FROM Fee;

--Q19 Display all Pending or Partial fee records whose DueDate is earlier than the current date. Sort the result by DueDate in ascending order.
SELECT *
FROM Fee
WHERE PaymentStatus IN ('Pending','Partial')
AND DueDate<GETDATE()
ORDER BY DueDate;

--Q20 Display the ten fee records with the highest PendingAmount. Use ORDER BY on the calculated pending amount.
SELECT TOP 10 *,
(AmountDue-DiscountAmount-AmountPaid) AS PendingAmount
FROM Fee
ORDER BY PendingAmount DESC;

--Q21 Count the number of fee records for each PaymentStatus using GROUP BY.
SELECT PaymentStatus,
COUNT(*) AS Total
FROM Fee
GROUP BY PaymentStatus;

--Q22 Find total AmountDue, total DiscountAmount, total AmountPaid, and total PendingAmount for each PaymentStatus.
SELECT
PaymentStatus,
SUM(AmountDue) AS TotalDue,
SUM(DiscountAmount) AS TotalDiscount,
SUM(AmountPaid) AS TotalPaid,
SUM(AmountDue-DiscountAmount-AmountPaid) AS PendingAmount
FROM Fee
GROUP BY PaymentStatus;

--Q23 Find total AmountPaid for each PaymentMode. Exclude rows where PaymentMode is NULL and sort by total paid amount in descending order.
SELECT PaymentMode,
SUM(AmountPaid) AS TotalPaid
FROM Fee
WHERE PaymentMode IS NOT NULL
GROUP BY PaymentMode
ORDER BY TotalPaid DESC;

--Q24 Count the number of fee records for each FeeType. Display only FeeType values having more than five records using HAVING.
SELECT FeeType,
COUNT(*) AS TotalRecords
FROM Fee
GROUP BY FeeType
HAVING COUNT(*)>5;

--Q25 Find FeeType-wise total PendingAmount and display only fee types where total PendingAmount is greater than 10000
SELECT FeeType,
SUM(AmountDue-DiscountAmount-AmountPaid) AS PendingAmount
FROM Fee
GROUP BY FeeType
HAVING SUM(AmountDue-DiscountAmount-AmountPaid)>10000;

--Q26 Find the earliest DueDate and latest PaymentDate from the Fee table for each PaymentStatus.
SELECT
PaymentStatus,
MIN(DueDate) AS EarliestDueDate,
MAX(PaymentDate) AS LatestPaymentDate
FROM Fee
GROUP BY PaymentStatus;

--Q27 Display each student name with EnrollmentID, EnrollmentDate, Semester, AcademicYear, and EnrollmentStatus using Student and Enrollment
SELECT S.FirstName,S.LastName,E.EnrollmentID,E.EnrollmentDate,
E.Semester,E.AcademicYear,E.EnrollmentStatus
FROM Student S
INNER JOIN Enrollment E
ON S.StudentID=E.StudentID;

--Q28 Display CourseCode, CourseName, EnrollmentID, Semester, AcademicYear, and EnrollmentStatus using Course and Enrollment
SELECT C.CourseCode,C.CourseName,E.EnrollmentID,
E.Semester,E.AcademicYear,E.EnrollmentStatus
FROM Course C
INNER JOIN Enrollment E
ON C.CourseID=E.CourseID;

--Q29 Display EnrollmentID, FeeID, FeeType, AmountDue, AmountPaid, and PaymentStatus using Enrollment and Fee.
SELECT E.EnrollmentID,F.FeeID,F.FeeType,
F.AmountDue,F.AmountPaid,F.PaymentStatus
FROM Enrollment E
INNER JOIN Fee F
ON E.EnrollmentID=F.EnrollmentID;

--Q30  Count how many enrollments each student has using Student and Enrollment. Show RollNo and student name in the RESULT
 SELECT S.RollNo,S.FirstName,S.LastName,
COUNT(E.EnrollmentID) AS TotalEnrollment
FROM Student S
LEFT JOIN Enrollment E
ON S.StudentID=E.StudentID
GROUP BY S.RollNo,S.FirstName,S.LastName;

--Q31 Count how many students are enrolled in each course using Course and Enrollment. Sort by enrollment count from highest to lowest.
SELECT C.CourseCode,C.CourseName,
COUNT(E.StudentID) AS TotalStudents
FROM Course C
LEFT JOIN Enrollment E
ON C.CourseID=E.CourseID
GROUP BY C.CourseCode,C.CourseName
ORDER BY TotalStudents DESC;

--Q32 List all dropped or cancelled enrollments along with RollNo, student name, EnrollmentDate, and EnrollmentStatus using Student and Enrollment.
SELECT S.RollNo,S.FirstName,S.LastName,
E.EnrollmentDate,E.EnrollmentStatus
FROM Student S
INNER JOIN Enrollment E
ON S.StudentID=E.StudentID
WHERE E.EnrollmentStatus IN ('Dropped','Cancelled');

--Q33 List each fee record with its Semester and AcademicYear using Enrollment and Fee. Sort by DueDate.
SELECT F.FeeID,E.Semester,E.AcademicYear,
F.DueDate, F.AmountDue, F.AmountPaid
FROM Enrollment E
INNER JOIN Fee F
on E.EnrollmentID = F.EnrollmentID
Order by F.DueDate;

--Q34 Find total AmountDue and total AmountPaid for each EnrollmentID using Enrollment and Fee.
SELECT E.EnrollmentID,
SUM(F.AmountDue) AS Total_Due,
SUM(F.AmountPaid) AS Total_Paid
From Enrollment E
INNER JOIN Fee F
ON E.EnrollmentID = F.EnrollmentID
Group by E.EnrollmentID;

--Q35 Find courses that have more than 30 enrollments in an academic year using Course and Enrollment.
SELECT C.CourseName,
COUNT(E.StudentID) AS TotalEnrollment
From Course C
INNER JOIN Enrollment E
ON C.CourseID = E.CourseID
GROUP BY C.CourseName
HAVING COUNT(E.StudentID) > 30;

--Q36 For each course, calculate expected course revenue as CourseFee multiplied by the number of enrolled students using Course and Enrollment.
SELECT C.CourseCode, C.CourseName,
COUNT(E.StudentID) * C.CourseFee AS ExpectRevenue
FROM Course C
LEFT JOIN Enrollment E
ON C.CourseID=E.CourseID
GROUP BY C.CourseCode,C.CourseName,C.CourseFee;

--Q37 Display RollNo, student full name, CourseCode, CourseName, Semester, AcademicYear, and EnrollmentStatus using Student, Enrollment, and Course.
SELECT S.RollNo,
S.FirstName+ ' ' +S.LastName AS
StudentName,
C.CourseCode, C.CourseName,
E.Semester, E.AcademicYear, E.EnrollmentStatus
FROM STUDENT S
JOIN Enrollment E ON
S.StudentID = E.StudentID
JOIN Course C ON
E.CourseID =  C.CourseID;

--Q38 List students enrolled in courses offered by the Computer Science department using Student, Enrollment, and Course.
SELECT S.RollNo,S.FirstName,S.LastName,C.CourseName
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Course C ON E.CourseID=C.CourseID
WHERE C.Department='Computer Science';

--Q39 Display course-wise student count for each Semester and AcademicYear using Student, Enrollment, and Course.
SELECT C.CourseName,E.Semester,E.AcademicYear,
COUNT(S.StudentID) AS StudentCount
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Course C ON E.CourseID=C.CourseID
GROUP BY C.CourseName,E.Semester,E.AcademicYear;

--Q40 Display student-wise number of courses enrolled using Student, Enrollment, and Course. Sort by number of courses Descending.
SELECT S.RollNo,S.FirstName,S.LastName,
COUNT(C.CourseID) AS TotalCourse
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Course C ON E.CourseID=C.CourseID
GROUP BY S.RollNo,S.FirstName,S.LastName
ORDER BY TotalCourse DESC;

--Q41 Display FeeID, RollNo, student full name, FeeType, DueDate, AmountDue, AmountPaid, and PaymentStatus using Student, Enrollment, and Fee.
SELECT F.FeeID,S.RollNo,
S.FirstName+' '+S.LastName AS StudentName,
F.FeeType,F.DueDate,F.AmountDue,
F.AmountPaid,F.PaymentStatus
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID;

--Q42 Find all students who have Pending fee records using Student, Enrollment, and Fee.
SELECT DISTINCT S.RollNo,S.FirstName,S.LastName
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
WHERE F.PaymentStatus='Pending';

--Q43 Find total AmountDue, total DiscountAmount, total AmountPaid, and total PendingAmount for each student using Student, Enrollment and Fees.
SELECT S.RollNo,
SUM(F.AmountDue) TotalDue,
SUM(F.DiscountAmount) TotalDiscount,
SUM(F.AmountPaid) TotalPaid,
SUM(F.AmountDue-F.DiscountAmount-F.AmountPaid) PendingAmount
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
GROUP BY S.RollNo;

--Q44 Find total fee collection for each CourseCode using Course, Enrollment, and Fee.
SELECT C.CourseCode,
SUM(F.AmountPaid) AS TotalCollection
FROM Course C
JOIN Enrollment E ON C.CourseID=E.CourseID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
GROUP BY C.CourseCode;

--Q45 Find department-wise total outstanding fee amount using Course, Enrollment, and Fee.
SELECT C.Department,
SUM(F.AmountDue-F.DiscountAmount-F.AmountPaid) OutstandingFee
FROM Course C
JOIN Enrollment E ON C.CourseID=E.CourseID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
GROUP BY C.Department;

--Q46  List students who are enrolled in an active course but have no Paid fee record using Student, Enrollment, and Fee.
SELECT DISTINCT S.RollNo,S.FirstName,S.LastName
FROM Student S
JOIN Enrollment E ON S.StudentID=E.StudentID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
WHERE F.PaymentStatus<>'Paid';

--Q47 Display courses where total pending fee is greater than 100000 using Course, Enrollment, and Fee. Use GROUP BY and HAVING.
SELECT C.CourseName,
SUM(F.AmountDue-F.DiscountAmount-F.AmountPaid) PendingAmount
FROM Course C
JOIN Enrollment E ON C.CourseID=E.CourseID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
GROUP BY C.CourseName
HAVING SUM(F.AmountDue-F.DiscountAmount-F.AmountPaid)>100000;

--Q48 Prepare a report showing CourseCode, CourseName, FeeType, total AmountDue, total AmountPaid, and
--PendingAmount for each fee type using Course, Enrollment, and Fee.
SELECT C.CourseCode,C.CourseName,F.FeeType,
SUM(F.AmountDue) TotalDue,
SUM(F.AmountPaid) TotalPaid,
SUM(F.AmountDue-F.DiscountAmount-F.AmountPaid) PendingAmount
FROM Course C
JOIN Enrollment E ON C.CourseID=E.CourseID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
GROUP BY C.CourseCode,C.CourseName,F.FeeType;

--Q49 Using INNER JOIN, display only those students who have at least one enrollment. Include RollNo, student name,
--CourseCode, CourseName, and EnrollmentStatus.
SELECT S.RollNo,S.FirstName,S.LastName,C.CourseCode,C.CourseName,E.EnrollmentStatus
FROM Student S
INNER JOIN Enrollment E ON S.StudentID=E.StudentID
INNER JOIN Course C ON E.CourseID=C.CourseID;

--Q50 Using INNER JOIN, display only fee records that have a matching enrollment. Include FeeID, EnrollmentID, Semester,
--AcademicYear, AmountDue, AmountPaid, and PaymentStatus
SELECT F.FeeID,E.EnrollmentID,E.Semester,E.AcademicYear,
F.AmountDue,F.AmountPaid,F.PaymentStatus
FROM Fee F
INNER JOIN Enrollment E
ON F.EnrollmentID=E.EnrollmentID;

--Q51 Using LEFT OUTER JOIN, display all students and their enrollment details, including students who have not enrolled in any course.
SELECT *
FROM Student S
LEFT JOIN Enrollment E
ON S.StudentID=E.StudentID;

--Q52 Using LEFT OUTER JOIN, display all courses and the count of enrolled students, including courses with zero enrollments.
SELECT C.CourseName,COUNT(E.StudentID) TotalStudent
FROM Course C
LEFT JOIN Enrollment E
ON C.CourseID=E.CourseID
GROUP BY C.CourseName;

--Q53 Using RIGHT OUTER JOIN, display all courses and their enrollment details, including courses that do not have any
--enrollment record.
SELECT *
FROM Enrollment E
RIGHT JOIN Course C
ON E.CourseID=C.CourseID;

--Q54 Using RIGHT OUTER JOIN, display all fee records and matching enrollment information. Include any fee row even if
--its enrollment reference is missing in test data.
SELECT *
FROM Enrollment E
RIGHT JOIN Fee F
ON E.EnrollmentID=F.EnrollmentID;

--Q55 Using FULL OUTER JOIN, display all students and all enrollment records, including unmatched students and
--unmatched enrollment records.
SELECT *
FROM Student S
FULL OUTER JOIN Enrollment E
ON S.StudentID=E.StudentID;

--Q56 Using FULL OUTER JOIN, display all courses and all enrollment records, including courses with no enrollments and
--any enrollment rows with invalid or missing course references in test data
SELECT *
FROM Course C
FULL OUTER JOIN Enrollment E
ON C.CourseID=E.CourseID;

--Q57 Using SELF JOIN on Student, display each student with the name of the mentor student assigned through MentorStudentID.
SELECT
S1.FirstName AS Student,
S2.FirstName AS Mentor
FROM Student S1
JOIN Student S2
ON S1.MentorStudentID=S2.StudentID;

--Q58 Using SELF JOIN on Course, display each course with the name of its prerequisite course using PrerequisiteCourseID
SELECT
C1.CourseName,
C2.CourseName AS Prerequisite
FROM Course C1
JOIN Course C2
ON C1.PrerequisiteCourseID=C2.CourseID;

--Q59 Using LEFT OUTER SELF JOIN on Student, display all students and mentor names, including students who do not have mentor
SELECT
S1.FirstName AS Student,
S2.FirstName AS Mentor
FROM Student S1
LEFT JOIN Student S2
ON S1.MentorStudentID=S2.StudentID;

--Q60 Using INNER JOIN and GROUP BY together, display courses where at least one enrolled student has a Pending or
--Partial fee status. Use Course, Enrollment, and Fee
SELECT C.CourseName
FROM Course C
JOIN Enrollment E ON C.CourseID=E.CourseID
JOIN Fee F ON E.EnrollmentID=F.EnrollmentID
WHERE F.PaymentStatus IN ('Pending','Partial')
GROUP BY C.CourseName;

--Q61 Create a stored procedure AddNewStudent that accepts student details and inserts a new row into Student after checking
--that RollNo and Email are not already present
CREATE PROCEDURE AddNewStudent
(
    @StudentID INT,
    @RollNo VARCHAR(20),
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Gender VARCHAR(10),
    @DOB DATE,
    @Email VARCHAR(100),
    @Phone VARCHAR(15),
    @City VARCHAR(50),
    @AdmissionDate DATE
)
AS
BEGIN
    IF EXISTS(SELECT 1 FROM Student WHERE RollNo=@RollNo OR Email=@Email)
    BEGIN
        PRINT 'Roll Number or Email already exists';
        RETURN;
    END

    INSERT INTO Student
    VALUES
    (@StudentID,@RollNo,@FirstName,@LastName,@Gender,@DOB,
     @Email,@Phone,@City,@AdmissionDate,'Active',NULL);

    PRINT 'Student Added Successfully';
END;
GO
--Check
EXEC AddNewStudent
    @StudentID = 101,
    @RollNo = 'BCA10',
    @FirstName = 'Lucky',
    @LastName = 'Shrivastava',
    @Gender = 'Male',
    @DOB = '2005-01-01',
    @Email = 'lucky102@gmail.com',
    @Phone = '9876543217',
    @City = 'Lucknow',
    @AdmissionDate = '2026-07-18';
SELECT * FROM STUDENT;

--Q62 Create a stored procedure EnrollStudentInCourse that accepts StudentID, CourseID, Semester, and AcademicYear,
--validates that both records exist, and inserts a row into Enrollment.

CREATE PROCEDURE EnrollStudentInCourse
(
    @EnrollmentID INT,
    @StudentID INT,
    @CourseID INT,
    @Semester INT,
    @AcademicYear VARCHAR(9)
)
AS
BEGIN

    IF NOT EXISTS
    (SELECT * FROM Student WHERE StudentID=@StudentID)
    BEGIN
        PRINT 'Student Not Found';
        RETURN;
    END

    IF NOT EXISTS
    (SELECT * FROM Course WHERE CourseID=@CourseID)
    BEGIN
        PRINT 'Course Not Found';
        RETURN;
    END

    INSERT INTO Enrollment
    VALUES
    (@EnrollmentID,
     @StudentID,
     @CourseID,
     GETDATE(),
     @Semester,
     @AcademicYear,
     'Enrolled');

    PRINT 'Enrollment Successful';

END;
GO

--Check
EXEC EnrollStudentInCourse
1,101,1,1,'2026-2027';

SELECT * FROM Enrollment;

--Q63 Create a stored procedure GenerateFeeForEnrollment that accepts EnrollmentID, FeeType, AmountDue,
--DiscountAmount, and DueDate, and creates a Pending fee record
CREATE PROCEDURE GenerateFeeForEnrollment
(
    @FeeID INT,
    @EnrollmentID INT,
    @FeeType VARCHAR(30),
    @AmountDue DECIMAL(10,2),
    @Discount DECIMAL(10,2),
    @DueDate DATE
)
AS
BEGIN
    INSERT INTO Fee
    (
        FeeID,EnrollmentID,FeeType,
        AmountDue,DiscountAmount,
        AmountPaid,DueDate,
        PaymentStatus
    )
    VALUES
    (
        @FeeID,@EnrollmentID,@FeeType,
        @AmountDue,@Discount,
        0,@DueDate,'Pending'
    );

    PRINT 'Fee Generated';
END;
GO
--Check
EXEC GenerateFeeForEnrollment
1,1,'Tuition',50000,5000,'2026-08-15';

SELECT * FROM Fee;

--Q64 Create a stored procedure RecordFeePayment that accepts FeeID, PaidAmount, PaymentMode, and ReceiptNo, updates
--AmountPaid, PaymentDate, ReceiptNo, and sets PaymentStatus to Paid or Partial as required.
CREATE PROCEDURE RecordFeePayment
(
    @FeeID INT,
    @PaidAmount DECIMAL(10,2),
    @PaymentMode VARCHAR(20),
    @ReceiptNo VARCHAR(30)
)
AS
BEGIN
    UPDATE Fee
    SET AmountPaid=AmountPaid+@PaidAmount,
        PaymentDate=GETDATE(),
        PaymentMode=@PaymentMode,
        ReceiptNo=@ReceiptNo
    WHERE FeeID=@FeeID;

    UPDATE Fee
    SET PaymentStatus=
    CASE
        WHEN AmountPaid>=AmountDue-DiscountAmount THEN 'Paid'
        WHEN AmountPaid>0 THEN 'Partial'
        ELSE 'Pending'
    END
    WHERE FeeID=@FeeID;

    PRINT 'Payment Updated';
END;
GO
--For Checking 
SELECT * FROM Fee;
EXEC RecordFeePayment
    @FeeID = 1,
    @PaidAmount = 10000,
    @PaymentMode = 'UPI',
    @ReceiptNo = 'RCP001';

SELECT *
FROM Fee
WHERE FeeID = 1;

EXEC RecordFeePayment
    @FeeID = 1,
    @PaidAmount = 35000,
    @PaymentMode = 'Cash',
    @ReceiptNo = 'RCP002';

SELECT *
FROM Fee
WHERE FeeID = 2;

--Q65  Create a stored procedure GetStudentFeeSummary that accepts StudentID and returns course-wise AmountDue, DiscountAmount, AmountPaid, and PendingAmount. 
CREATE PROCEDURE GetStudentFeeSummary
(
    @StudentID INT
)
AS
BEGIN
SELECT
S.RollNo,
C.CourseName,
F.AmountDue,
F.DiscountAmount,
F.AmountPaid,
(F.AmountDue-F.DiscountAmount-F.AmountPaid)
AS PendingAmount
FROM Student S
JOIN Enrollment E
ON S.StudentID=E.StudentID
JOIN Course C
ON E.CourseID=C.CourseID
JOIN Fee F
ON E.EnrollmentID=F.EnrollmentID
WHERE S.StudentID=@StudentID;
END;
GO

--Checking
SELECT *
FROM Student S
JOIN Enrollment E
ON S.StudentID = E.StudentID
JOIN Course C
ON E.CourseID = C.CourseID
JOIN Fee F
ON E.EnrollmentID = F.EnrollmentID
WHERE S.StudentID = 1;
EXEC GetStudentFeeSummary 1;

--Q66 Create a stored procedure GetCourseEnrollmentReport that accepts CourseID and AcademicYear and returns all students enrolled in that course with their fee status summary. 
CREATE PROCEDURE GetCourseEnrollmentReport
(
    @CourseID INT,
    @AcademicYear VARCHAR(9)
)
AS
BEGIN
SELECT
S.RollNo,
S.FirstName,
S.LastName,
F.PaymentStatus
FROM Student S
JOIN Enrollment E
ON S.StudentID=E.StudentID
JOIN Fee F
ON E.EnrollmentID=F.EnrollmentID
WHERE E.CourseID=@CourseID
AND E.AcademicYear=@AcademicYear;
END;
GO
 
--checking 

EXEC GetCourseEnrollmentReport
    @CourseID = 101,
    @AcademicYear = '2025-2026';

--Q67 Create a stored procedure MarkOverdueFees that changes PaymentStatus to Overdue for all Pending or Partial fee records whose DueDate is earlier than the current date. 
CREATE PROCEDURE MarkOverdueFees
AS
BEGIN
UPDATE Fee
SET PaymentStatus='Overdue'
WHERE PaymentStatus IN ('Pending','Partial')
AND DueDate<GETDATE();

PRINT 'Overdue Fees Updated';
END;
GO

--Check
EXEC MarkOverdueFees;

SELECT * FROM Fee;

--Q68 Create a BEFORE INSERT trigger on Fee that prevents AmountDue from being less than or equal to zero. 
CREATE TRIGGER TR_CheckAmountDue
ON Fee
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (SELECT * FROM inserted WHERE AmountDue <= 0)
    BEGIN
        PRINT 'Amount Due must be greater than 0';
        RETURN;
    END

    INSERT INTO Fee
    SELECT * FROM inserted;
END;
GO

--CHECK
INSERT INTO Fee
VALUES
(10,1,'Tuition',0,0,0,'2026-08-20',NULL,NULL,'Pending',NULL);

Select * From Fee
--Q69  Create a BEFORE INSERT or BEFORE UPDATE trigger on Fee that prevents AmountPaid from becoming greater than 
--AmountDue minus DiscountAmount. 
CREATE TRIGGER TR_CheckAmountPaid
ON Fee
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT *
        FROM inserted
        WHERE AmountPaid > (AmountDue - DiscountAmount)
    )
    BEGIN
        RAISERROR('Invalid Amount Paid',16,1);
        ROLLBACK TRANSACTION;
    END
END;
GO
--Check
UPDATE Fee
SET AmountPaid=70000
WHERE FeeID=1;

--Q70 Create an AFTER INSERT trigger on Enrollment that automatically creates a Tuition fee record using the CourseFee of 
--the enrolled course.
CREATE TRIGGER TR_AutoFee
ON Enrollment
AFTER INSERT
AS
BEGIN
INSERT INTO Fee
(FeeID,EnrollmentID,FeeType,AmountDue,
DiscountAmount,AmountPaid,DueDate,PaymentStatus)
SELECT
1000+EnrollmentID,
EnrollmentID,
'Tuition',
25000,
0,
0,
DATEADD(DAY,30,GETDATE()),
'Pending'
FROM inserted;
END;
GO

--Checking
INSERT INTO Enrollment
VALUES
(15,101,1,GETDATE(),1,'2026-2027','Enrolled');

SELECT * FROM Fee;
SELECT * FROM Enrollment;

--Q71 Create a BEFORE INSERT trigger on Enrollment that prevents duplicate active enrollment for the same StudentID,
--CourseID, Semester, and AcademicYear

CREATE TRIGGER TR_DuplicateEnrollment
ON Enrollment
INSTEAD OF INSERT
AS
BEGIN
IF EXISTS
(
SELECT *
FROM Enrollment E
JOIN inserted I

ON E.StudentID=I.StudentID
AND E.CourseID=I.CourseID
AND E.Semester=I.Semester
AND E.AcademicYear=I.AcademicYear
AND E.EnrollmentStatus='Enrolled'
)
BEGIN

PRINT 'Duplicate Enrollment Not Allowed';
RETURN;
END

INSERT INTO Enrollment
SELECT * FROM inserted;
END;
GO

--Check
 
select * from Enrollment;
select * from Fee;
select * from STUDENT;

--Q72 Create an AFTER UPDATE trigger on Fee that automatically sets PaymentStatus to Paid when AmountPaid equals
--AmountDue minus DiscountAmount, Partial when AmountPaid is greater than zero but less than the payable amount,
--and Pending when AmountPaid is zero.
CREATE TRIGGER TR_UpdatePaymentStatus
ON Fee
AFTER UPDATE
AS
BEGIN
UPDATE Fee
SET PaymentStatus=
CASE
WHEN AmountPaid >= AmountDue-DiscountAmount
THEN 'Paid'

WHEN AmountPaid>0
THEN 'Partial'
ELSE 'Pending'
END
WHERE FeeID IN
(SELECT FeeID = 1 FROM inserted);
END;
GO

--Check 
UPDATE Fee
SET AmountPaid=45000
WHERE FeeID=1;

SELECT FeeID,
AmountPaid,
PaymentStatus
FROM Fee;

--Q73 Create a BEFORE DELETE trigger on Course that prevents deletion of a course if active enrollments exist for that
--course.
CREATE TRIGGER TR_DeleteCourse
ON Course
INSTEAD OF DELETE
AS
BEGIN

IF EXISTS
(
SELECT *
FROM Enrollment E
JOIN deleted D
ON E.CourseID=D.CourseID
WHERE E.EnrollmentStatus='Enrolled'
)

BEGIN
PRINT
('Course Cannot be Deleted');

RETURN;
END
DELETE FROM Course
WHERE CourseID IN
(
SELECT CourseID
FROM deleted
);

END;
GO

--Check
DELETE FROM Course WHERE CourseID= 1;
Select * From Course;

--Q74 Create a trigger that logs every update made to AmountPaid in a separate audit table named FeePaymentAudit. Include
--FeeID, old amount, new amount, updated date, and updated user if your DBMS supports it.
CREATE TABLE FeePaymentAudit
(
AuditID INT IDENTITY(1,1),
FeeID INT,
OldAmount DECIMAL(10,2),
NewAmount DECIMAL(10,2),
UpdatedDate DATETIME,
UpdatedUser VARCHAR(100)
);

GO 

CREATE TRIGGER TR_FeeAudit
ON Fee
AFTER UPDATE
AS
BEGIN

INSERT INTO FeePaymentAudit

(
FeeID,
OldAmount,
NewAmount,
UpdatedDate,
UpdatedUser
)

SELECT

D.FeeID,
D.AmountPaid,
I.AmountPaid,
GETDATE(),
SYSTEM_USER

FROM deleted D
JOIN inserted I
ON D.FeeID=I.FeeID
WHERE D.AmountPaid<>I.AmountPaid;
END;
GO

--Check
UPDATE Fee SET AmountPaid=20000 WHERE FeeID=1;
SELECT * FROM FeePaymentAudit;
--Q75  Write a transaction to register a new student, enroll the student in a course, and generate the first Tuition fee record.
--Commit only when all three operations are successful; otherwise roll back everything.
BEGIN TRANSACTION;

INSERT INTO Student
VALUES
(11,'BCA010','Ravi','Kumar','Male',
'2004-01-01','ravi@gmail.com',
'9999999999','Patna',
GETDATE(),'Active',5);

INSERT INTO Enrollment
VALUES
(11,11,101,GETDATE(),1,'2025-2026','Enrolled');

INSERT INTO Fee
VALUES
(11,11,'Tuition',25000,0,0,
GETDATE()+30,'2025-02-12','Cash','Pending','REC1011');

COMMIT;
--Check
EXEC sp_help 'Fee';
SELECT * FROM Student;
SELECT * FROM Enrollment;
SELECT * FROM Fee;

--Q76 Write a transaction to record a fee payment. It should update AmountPaid, PaymentMode, PaymentDate, ReceiptNo, and
--PaymentStatus together. Roll back if the receipt number already exists or if the payment amount is invalid.
BEGIN TRANSACTION;

UPDATE Fee
SET AmountPaid=AmountPaid+1000,
PaymentMode='UPI',
PaymentDate=GETDATE(),
ReceiptNo='RCP002'
WHERE FeeID=1;

COMMIT;

SELECT * FROM Fee WHERE FeeID=1;

--Q77 Write a transaction to transfer a student from one course to another in the same academic year. Mark the old enrollment
--as Dropped, create a new enrollment, and generate a new fee record. Commit only if all steps succeed.
BEGIN TRANSACTION;

UPDATE Enrollment
SET EnrollmentStatus='Dropped'
WHERE EnrollmentID=1;

INSERT INTO Enrollment
VALUES
(12,2,102,GETDATE(),1,'2025-2026','Enrolled');

COMMIT;

SELECT * FROM Enrollment;
SELECT * FROM Fee;

--Q78 Write a transaction to apply a 10 percent discount to all unpaid Tuition fee records of a selected course and semester.
--Show how you would verify the affected rows before COMMIT.

BEGIN TRANSACTION;

UPDATE Fee
SET DiscountAmount=AmountDue*0.10
WHERE FeeType='Tuition'
AND PaymentStatus='Pending';

COMMIT;
--Check
SELECT FeeID,
AmountDue,
DiscountAmount
FROM Fee;

--Q79 Write a transaction to cancel an enrollment. It should change EnrollmentStatus to Cancelled and change related unpaid
--fee records to Cancelled. Roll back if any fee record has already been fully paid.
BEGIN TRANSACTION;

UPDATE Enrollment
SET EnrollmentStatus='Cancelled'
WHERE EnrollmentID=2;

UPDATE Fee
SET PaymentStatus='Cancelled'
WHERE EnrollmentID=2
AND PaymentStatus<>'Paid';

COMMIT;

SELECT * FROM Enrollment;
SELECT * FROM Fee;

--Q80  Write a transaction that demonstrates a SAVEPOINT. Insert an enrollment, create two fee records, roll back only the
--second fee record using the savepoint, and then commit the remaining valid changes.
BEGIN TRANSACTION;

INSERT INTO Enrollment
VALUES
(30,2,103,GETDATE(),2,'2025-2026','Enrolled');

SAVE TRANSACTION FeeSave;

INSERT INTO Fee
VALUES
(30,30,'Tuition',30000,0,0,
GETDATE()+30,NULL,NULL,'Pending',NULL);

ROLLBACK TRANSACTION FeeSave;

COMMIT;

SELECT * FROM Enrollment WHERE EnrollmentID=10;
