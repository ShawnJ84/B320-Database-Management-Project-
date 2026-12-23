/***********************************************************************************
	Developers: Carey, Autumn & Johnson, Shawn
	Project Manager: Walker, Victoria
	Course: B320
	Semester: Fall 2026
	Assignment: Final Project
***********************************************************************************/


SET NOCOUNT ON


-------------------- Remove Existing Drop Funcation --------------------------------

DROP Function IF EXISTS dbo.fn_GetSemesterGPA

-------------------- Remove Existing Drop Tables -----------------------------------
DROP View IF EXISTS dbo.v1_Completion_Report
DROP View IF EXISTS dbo.v2a_Student_Progress_Report_InProgress 
DROP View IF EXISTS dbo.v2b_Student_Progress_Report_AcademicProbation 
DROP View IF EXISTS dbo.v3_Student_GPA_Report
DROP View IF EXISTS dbo.v4_Student_Academic_Probation_Report 
DROP View IF EXISTS dbo.v5_Student_Repeating_Courses_Report 
DROP View IF EXISTS dbo.v6_Course_Completion_Report  
DROP View IF EXISTS dbo.v7_Course_GPA_Bottom_Report  
DROP View IF EXISTS dbo.v8_Classroom_Usage_Report 
DROP View IF EXISTS dbo.v9a_Instructor_Teaching_Load_Classes_Report 
DROP View IF EXISTS dbo.v9b_Instructor_Teaching_Load_Students_Report
DROP VIEW IF EXISTS dbo.v10_Name_Change_Report
GO

-------------------- Create AP Functions -------------------------------------------

----- fn_GetSemesterGPA (Original Function) -----

CREATE OR ALTER FUNCTION dbo.fn_GetSemesterGPA
(
    @USCBID INT,
    @AcademicTermID INT
)
RETURNS DECIMAL (3,2)
AS
BEGIN 
    DECLARE @SemesterGPA DECIMAL (3,2)

    SELECT @SemesterGPA = CAST (
        SUM (CAST (G.Points AS DECIMAL(10,4)) * ISNULL(CC.MaxCredits,CC.MinCredits))
        / NULLIF(SUM(ISNULL(CC.MaxCredits, CC.MinCredits)), 0)
        AS DECIMAL (3,2) 
)
    
    FROM Enrollments AS E
    INNER JOIN Grades AS G
        ON E.GradeID = G.GradeID
    INNER JOIN CourseOfferings AS CO
        ON E.CourseOfferingID = CO.CourseOfferingID
    INNER JOIN Courses AS C
        ON CO.CourseID = C.CourseID
    INNER JOIN CourseCredits AS CC
        ON C.CreditID = CC.CreditID
    WHERE E.USCBID = @USCBID
      AND E.AcademicTermID = @AcademicTermID
      AND G.Points IS NOT NULL

      RETURN @SemesterGPA
END

GO
 

-------------------- Create AP Views -----------------------------------------------


----- v1_Completion_Report (Original Query) -----
/*
    At the beginning of each academic year, Dr. Canada must report the current number of Computer Science 
    students and alumni by student classification and major (i.e., 1st year CSCI, 2nd year CSCI, 
    3rd year CSCI, 4th year CSCI, alumni CSCI, 1st year ISAT, 2nd year ISAT, etc.). 
*/
GO

CREATE OR ALTER VIEW dbo.v1_Completion_Report
AS 
    SELECT                             -- Select the information we want
        COUNT(USCBID) AS TotalPeople,  -- counts the number of people using their student IDs.
        Classification,
        MajorDesc
    FROM USCBPersons

    WHERE Classification IN 
(
    '1st Year',
    '2nd Year',
    '3rd Year',
    '4th Year',
    'Alumni'
)
    AND MajorDesc IN ('CSCI','ISAT') -- pulls out results by major.
    GROUP BY [Classification], MajorDesc 

GO

SELECT *
FROM dbo.v1_Completion_Report
ORDER BY MajorDesc, Classification;



----- v2a_Student_Progress_Report_GoodStanding (Orignal Query) -----

/*
    Each semester, Dr. Canada must report the number of current Computer Science students that have a semester
    GPA of 2.0 or better. This information needs to be broken out by student classification and major. 
    This information should be broken out by student classification and major 
    (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.). 
*/
GO

CREATE OR ALTER VIEW dbo.v2a_Student_Progress_Report_GoodStanding
AS
WITH TermGPAs AS
    (
        SELECT DISTINCT
                A.AcademicTermID,
                A.AcademicPeriod,
                A.AcademicPeriodDesc,
                U.USCBID,
                U.LastName + ', ' + U.FirstName AS Name,
                U.Classification,
                U.MajorDesc,
                dbo.fn_GetSemesterGPA(U.USCBID, A.AcademicTermID) AS SemesterGPA
        FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID 
        INNER JOIN AcademicTerms AS A
            ON E.AcademicTermID = A.AcademicTermID
        WHERE U.MajorDesc LIKE '%CSCI%' OR U.MajorDesc LIKE '%ISAT%'                              -- searches inside the MajorDesc text for the letters CSCI or ISAT anywhere in the string,                                                                   
             AND U.Classification IN ('1st Year', '2nd Year', '3rd Year', '4th Year','Professor') -- rather than demanding an exact one-word match.
             AND U.PersonStatus IN ('Good Standing', 'Transfer', 'Probation')
    )
        SELECT 
                Name,
                AcademicPeriodDesc,
                Classification,
                MajorDesc,
                COUNT(USCBID) AS [GPA 2 Or Better]
        FROM TermGPAs
        WHERE SemesterGPA >= 2.00
        GROUP BY
            Name,
            AcademicPeriodDesc,
            Classification,
            MajorDesc;
GO

SELECT *
FROM dbo.v2a_Student_Progress_Report_GoodStanding
ORDER BY AcademicPeriodDesc, MajorDesc, Classification;


----- v2b_Student_Progress_Report_AcademicProbation  (Orignal Query) -----

/*
    Each semester, Dr. Canada must report the number of current Computer Science students that have a semester
    GPA less than 2.0. This information needs to be broken out by student classification and major. 
    This information should be broken out by student classification and major 
    (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.). 
*/

GO 
CREATE OR ALTER VIEW dbo.v2b_Student_Progress_Report_AcademicProbation 
AS
WITH TermGPAs AS
    (
        SELECT DISTINCT
                A.AcademicTermID,
                A.AcademicPeriod,
                A.AcademicPeriodDesc,
                U.USCBID,
                U.LastName + ', ' + U.FirstName AS Name,
                U.Classification,
                U.MajorDesc,
                dbo.fn_GetSemesterGPA(U.USCBID, A.AcademicTermID) AS SemesterGPA
        FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID 
        INNER JOIN AcademicTerms AS A
            ON E.AcademicTermID = A.AcademicTermID
        WHERE U.MajorDesc LIKE '%CSCI%' OR U.MajorDesc LIKE '%ISAT%'
             AND U.Classification IN ('1st Year', '2nd Year', '3rd Year', '4th Year','Professor')
             AND U.PersonStatus IN ('Good Standing', 'Transfer', 'Probation')
    )
        SELECT 
                Name,
                AcademicPeriodDesc,
                Classification,
                MajorDesc,
                COUNT(USCBID) AS [GPA 2 Or Less]
        FROM TermGPAs
        WHERE SemesterGPA < 2.00
        GROUP BY
            Name,
            AcademicPeriodDesc,
            Classification,
            MajorDesc;
GO

SELECT *
FROM dbo.v2b_Student_Progress_Report_AcademicProbation 
ORDER BY AcademicPeriodDesc, MajorDesc, Classification;


----- v3_Student_GPA_Report (Orignal Query) -----
/*
    Each semester, Dr. Canada must report the number of current Computer Science students by "GPA range".
    That is, the number of students with their overall GPA in the A range, the number with a GPA in the B+ range,
    the number with a GPA in the B range, etc. This information should be broken out by student classification 
    and major (i.e., 1st year CSCI, 2nd year CSCI, 3rd year CSCI, 4th year CSCI, 1st year ISAT, etc.). 
    Be sure to limit the results to current students (i.e., do NOT include alumni).
*/
GO
CREATE OR ALTER VIEW dbo.v3_Student_GPA_Report
AS
WITH OverallGPA AS
(
    SELECT
        U.USCBID,
        U.LastName + ', ' + U.FirstName AS Name,
        U.Classification,
        U.MajorDesc,
        (SUM(G.Points * CC.MinCredits)) / SUM(CC.MinCredits) AS TotalGPA
    FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID 
        INNER JOIN Grades AS G
            ON E.GradeID = G.GradeID 
        INNER JOIN CourseOfferings AS CO
            ON E.CourseOfferingID = CO.CourseOfferingID
        INNER JOIN Courses AS C
            ON CO.CourseID = C.CourseID
        INNER JOIN CourseCredits AS CC
            ON C.CreditID = CC.CreditID
    WHERE G.Points IS NOT NULL
        AND U.PersonStatus NOT IN ('Alumni')
    GROUP BY
        U.USCBID,
        U.LastName + ', ' + U.FirstName,
        U.Classification,
        U.MajorDesc
),

GPARanges AS
(
    SELECT
        USCBID,
        Name,
        Classification,
        MajorDesc,
        TotalGPA,
        CASE
            WHEN TotalGPA = 4.00 THEN 'A+'
            WHEN TotalGPA >= 3.50 THEN 'B+'
            WHEN TotalGPA >= 3.00 THEN 'B'
            WHEN TotalGPA >= 2.50 THEN 'C+'
            WHEN TotalGPA >= 2.00 THEN 'C'
            WHEN TotalGPA >= 1.50 THEN 'D+'
            WHEN TotalGPA >= 1.00 THEN 'D'
            ELSE 'F'
        END AS GPARange
    FROM OverallGPA
)


SELECT
    Classification,
    MajorDesc,
    GPARange,
    COUNT(USCBID) AS NumberOfStudents
FROM GPARanges
GROUP BY
    Classification,
    MajorDesc,
    GPARange

GO

SELECT *
FROM dbo.v3_Student_GPA_Report
ORDER BY Classification, MajorDesc, GPARange

----- v4_Student_Academic_Probation_Report (Orignal Query) -----
/*
    To better assist their students, academic departments (such as Computer Science and Mathematics)
    need to know which of their students are struggling.  
    Each semester, Dr. Canada must identify the students who went on academic probation that semester 
    (i.e., their GPA fell below 2.0 at the end of the prior semester). For each student, include: their name,
    major, classification, semester GPA, and overall GPA. 
*/
GO
CREATE OR ALTER VIEW dbo.v4_Student_Academic_Probation_Report
AS
WITH StudentGPA AS
(
    SELECT-- Collects each student's information, calulates Gpa, uses course credits and weight the gpa.
        U.USCBID,
        U.LastName + ', ' + U.FirstName AS Name,
        U.Classification,
        U.MajorDesc,
        A.AcademicPeriodDesc,
        A.AcademicTermID,
       (SUM(G.Points * ISNULL(CC.MaxCredits, CC.MinCredits))) / SUM(ISNULL(CC.MaxCredits, CC.MinCredits)) AS TotalGPA
       -- multiplies the grade points by the course credits then divides by the total number of course credits.
   FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID
        INNER JOIN AcademicTerms AS A
            ON E.AcademicTermID = A.AcademicTermID
        INNER JOIN Grades AS G
            ON E.GradeID = G.GradeID
        INNER JOIN CourseOfferings AS CO
            ON E.CourseOfferingID = CO.CourseOfferingID
        INNER JOIN Courses AS C
            ON CO.CourseID = C.CourseID
        INNER JOIN CourseCredits AS CC
            ON C.CreditID = CC.CreditID
    WHERE A.SubAcademicTerm = '20 - 20 - BFT Full Term'
    GROUP BY
        U.USCBID,
        U.LastName + ', ' + U.FirstName,
        U.Classification,
        U.MajorDesc,
        A.AcademicPeriodDesc,
         A.AcademicTermID
),
PreviousSemester AS
(
    SELECT
        CurrentTerm.AcademicTermID AS CurrentTermID,
        MAX(PriorTerm.AcademicTermID) AS PriorTermID
    FROM AcademicTerms AS CurrentTerm
        INNER JOIN AcademicTerms AS PriorTerm
            ON CurrentTerm.SubAcademicTerm = PriorTerm.SubAcademicTerm
                AND PriorTerm.AcademicTermID < CurrentTerm.AcademicTermID
    WHERE CurrentTerm.SubAcademicTerm = '20 - 20 - BFT Full Term'
    GROUP BY CurrentTerm.AcademicTermID
),
OverallGPA AS
(
    SELECT
        U.USCBID,
        (SUM(G.Points * ISNULL(CC.MaxCredits, CC.MinCredits))) / SUM(ISNULL(CC.MaxCredits, CC.MinCredits)) AS TotalGPA
    FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID
        INNER JOIN Grades AS G
            ON E.GradeID = G.GradeID
        INNER JOIN CourseOfferings AS CO
            ON E.CourseOfferingID = CO.CourseOfferingID
        INNER JOIN Courses AS C
            ON CO.CourseID = C.CourseID
        INNER JOIN CourseCredits AS CC
            ON C.CreditID = CC.CreditID
    GROUP BY
        U.USCBID
)
SELECT
    CurrentGPA.Name,
    CurrentGPA.MajorDesc,
    CurrentGPA.Classification,
    StudentGPA.TotalGPA AS SemesterGPA,
    OGPA.TotalGPA AS OverallGPA,
    CurrentGPA.AcademicPeriodDesc
FROM StudentGPA
INNER JOIN PreviousSemester
    ON StudentGPA.AcademicTermID = PreviousSemester.PriorTermID
INNER JOIN StudentGPA AS CurrentGPA
    ON CurrentGPA.AcademicTermID = PreviousSemester.CurrentTermID
    AND StudentGPA.USCBID = CurrentGPA.USCBID
INNER JOIN OverallGPA AS OGPA
    ON CurrentGPA.USCBID = OGPA.USCBID
WHERE StudentGPA.TotalGPA < 2.0 -- shows us students whose GPA from the previous semester was below 2.0.
    
GO 

SELECT *
FROM dbo.v4_Student_Academic_Probation_Report
ORDER BY Name


----- v5_Student_Repeating_Courses_Report (Orignal Query) -----
/*
    To better assist their students, academic departments (such as Computer Science and Mathematics) 
    need to know which of their students have and/or are repeating courses.  
    At the beginning of each semester, Dr. Canada needs a list of students that 
    have and/or are currently repeating courses. The course, the semesters in which it was taken, 
    as well as the two respective grades are important, and need to be included. You should think
    of these as the initial attempt and the final attempt at the course. If the student is currently re-taking the course, 
    instead of a grade for the final attempt display 'in progress'. 
*/

--CREATE OR ALTER VIEW dbo.v5_Student_Repeating_Courses_Report
--AS
--WITH RepeatingCourses AS
--    (
--        SELECT 
--            U.USCBID,
--            E.EnrollmentID,
--            U.LastName + ', ' + U.FirstName AS Name,
--            U.Classification,
--            U.MajorDesc,
--            C.CourseID,
--            C.CourseNumber,
--            C.CourseTitle,
--            A.AcademicPeriodDesc,
--            A.AcademicPeriod,
--            G.LetterGrade

--        FROM USCBPersons AS U
--        INNER JOIN Enrollments AS E
--            ON U.USCBID = E.USCBID 
--        LEFT JOIN Grades AS G
--            ON E.GradeID = G.GradeID 
--        INNER JOIN CourseOfferings AS CO
--            ON E.CourseOfferingID = CO.CourseOfferingID
--        INNER JOIN Courses AS C
--            ON CO.CourseID = C.CourseID
--        INNER JOIN AcademicTerms AS A
--            ON CO.AcademicTermID = A.AcademicTermID
--        WHERE (U.MajorDesc LIKE '%CSCI%' OR U.MajorDesc LIKE '%ISAT%' OR U.MajorDesc LIKE '%MATH%')
--             AND U.Classification IN ('1st Year', '2nd Year', '3rd Year', '4th Year','Professor')
--),

--    NumberedAttempts AS
--    (
--        SELECT 
--                *,
--                COUNT(*) OVER (PARTITION BY USCBID, CourseID) 
--                AS NumberAttempts, -- Counts how many times each student attempted the same course.
--                ROW_NUMBER() OVER (PARTITION BY USCBID, CourseID ORDER BY AcademicPeriod ASC, EnrollmentID ASC) 
--                AS AttemptNumber -- Numbers attempts from newest to oldest.
--                -- AttemptNumber = 1 -> Initial attempt.
--                -- AttemptNumber = 2 -> Second attempt.
--                -- AttemptNumber = 3 -> Third/final attempt.
--        FROM RepeatingCourses
--)
--       SELECT
--            USCBID,
--            Name,
--            Classification,
--            MajorDesc,
--            CourseNumber,
--            CourseTitle,
--    MAX(CASE                      -- selected attempt's information into one row.
--            WHEN AttemptNumber = 1
--            THEN AcademicPeriodDesc
--        END) AS InitialSemester,
--    MAX(CASE
--            WHEN AttemptNumber = 1
--            THEN LetterGrade
--        END) AS InitialGrade,
--    MAX(CASE
--            WHEN AttemptNumber = NumberAttempts
--            THEN AcademicPeriodDesc
--        END) AS FinalSemester,
--    ISNULL(
--        MAX(CASE
--            WHEN AttemptNumber = NumberAttempts
--            THEN LetterGrade
--        END),
--        'In Progress'           -- Displays In Progress when running into NULL 
--    ) AS FinalGrade,
--    MAX(NumberAttempts) AS NumberAttempts

--FROM NumberedAttempts
--WHERE NumberAttempts > 1        -- Removes courses taken only once.
--GROUP BY
--    USCBID,
--    Name,
--    Classification,
--    MajorDesc,
--    CourseID,
--    CourseNumber,
--    CourseTitle

 -- select*
 -- from dbo.v5_Student_Repeating_Courses_Report
      
----- v5_Student_Repeating_Courses_Report (Final Query) -----
GO
CREATE OR ALTER VIEW dbo.v5_Student_Repeating_Courses_Report
AS

WITH RepeatingCourses AS
    (
        SELECT 
            U.USCBID,
            E.EnrollmentID,
            U.LastName + ', ' + U.FirstName AS Name,
            U.Classification,
            U.MajorDesc,
            C.CourseID,

       CASE
            WHEN C.CourseID IN (468, 469) THEN 468 
            ELSE C.CourseID
            END AS ReportingCourseID,
            C.CourseNumber,
            C.CourseTitle,
            A.AcademicPeriodDesc,
            A.AcademicPeriod,
            G.LetterGrade

        FROM USCBPersons AS U
        INNER JOIN Enrollments AS E
            ON U.USCBID = E.USCBID 
        LEFT JOIN Grades AS G
            ON E.GradeID = G.GradeID 
        INNER JOIN CourseOfferings AS CO
            ON E.CourseOfferingID = CO.CourseOfferingID
        INNER JOIN Courses AS C
            ON CO.CourseID = C.CourseID
        INNER JOIN AcademicTerms AS A
            ON CO.AcademicTermID = A.AcademicTermID
        WHERE (U.MajorDesc LIKE '%CSCI%' OR U.MajorDesc LIKE '%ISAT%')
             AND U.Classification IN ('1st Year', '2nd Year', '3rd Year', '4th Year','Professor')
),

    NumberedAttempts AS
    (
        SELECT 
            *,
            COUNT(*) OVER (PARTITION BY USCBID, ReportingCourseID) 
            AS NumberAttempts, -- Counts how many times each student attempted the same course.
            ROW_NUMBER() OVER (PARTITION BY USCBID, ReportingCourseID ORDER BY AcademicPeriod ASC, EnrollmentID ASC) 
            AS AttemptNumber -- Numbers attempts from newest to oldest.
            -- AttemptNumber = 1 -> Initial attempt.
            -- AttemptNumber = 2 -> Second attempt.
            -- AttemptNumber = 3 -> Third/final attempt.
        FROM RepeatingCourses
)
        SELECT
            USCBID,
            Name,
            Classification,
            MajorDesc,
            CourseNumber,
    MAX(CASE
            WHEN AttemptNumber = 1
            THEN CourseTitle
        END) AS CourseTitle,
    MAX(CASE                      -- selected attempt's information into one row.
            WHEN AttemptNumber = 1
            THEN AcademicPeriodDesc
        END) AS InitialSemester,
    MAX(CASE
            WHEN AttemptNumber = 1
            THEN LetterGrade
        END) AS InitialGrade,

    CASE
    WHEN 
        MAX(CASE
        WHEN AttemptNumber = NumberAttempts
        THEN LetterGrade
    END) IS NULL
    THEN 'In Progress'
    ELSE 
        MAX(CASE
        WHEN AttemptNumber = NumberAttempts
        THEN LetterGrade
    END)
        END AS FinalGrade,          

    MAX(NumberAttempts) AS NumberAttempts

FROM NumberedAttempts
WHERE NumberAttempts > 1        -- Removes courses taken only once.
GROUP BY
    USCBID,
    Name,
    Classification,
    MajorDesc,
    ReportingCourseID,
    CourseNumber
GO 


SELECT *
FROM dbo.v5_Student_Repeating_Courses_Report
ORDER BY Name, CourseNumber

--SELECT *
--FROM dbo.v5_Student_Repeating_Courses_Report
--WHERE USCBID = 11
--ORDER BY CourseNumber;

--SELECT *
--FROM dbo.v5_Student_Repeating_Courses_Report
--WHERE USCBID = 23;

--SELECT
--    CourseID,
--    CourseNumber,
--    CourseTitle
--FROM Courses
--WHERE CourseNumber = 'B320';

--SELECT
--    CourseID,
--    CourseNumber,
--    CourseTitle,
--    CourseDesc
--FROM Courses
--WHERE CourseID IN (468, 469);



----- v6_Course_Completion_Report (Orignal Query) -----
/*
    Each semester, Dr. Canada has to report all classes offered by the Department of Computer Science and Mathematics.  
    For each of these courses, the number and percentage of computer science students who successfully complete 
    the course with a grade of C or better must be listed. Also required are the number and percentage of computer 
    science students who do NOT successfully complete the course with a grade of C or better. 
*/

--CREATE VIEW v6_Course_Completion_Report 
--AS
--SELECT
--	S.Subject,
--	C.CourseNumber,
--	C.CourseTitle,
--	C.CourseDesc 

--FROM Subjects AS S
--	INNER JOIN Courses AS C
--	ON S.SubjectID = C.SubjectID 
--WHERE S.Subject IN ('ISAT','CSCI','MATH')  
--GO

--SELECT *
--FROM v6_Course_Completion_Report;

----- v6_Course_Completion_Report (Final Query) -----

GO
CREATE OR ALTER VIEW dbo.v6_Course_Completion_Report
AS

SELECT
    S.Subject,
    A.AcademicPeriodDesc,
    C.CourseNumber,
    C.CourseTitle,
    C.CourseDesc,

    COUNT(E.EnrollmentID) AS TotalStudents, -- counts the recods, identifies enrollments, gives result with colun name 

    -- Successful students: C or better
    SUM(
        CASE
        WHEN G.Points >= 2.00 THEN 1
        ELSE 0
        END
    ) AS SuccessfulStudents,

    -- Successful percentage
    CAST(
        100.0 *  -- multiplying by 100 and convert results into percentage 
    SUM(
        CASE
        WHEN G.Points >= 2.00 THEN 1
        ELSE 0
        END
        )
        / NULLIF(COUNT(G.GradeID), 0)
        AS DECIMAL(5,2)
    )   AS SuccessfulPercent,

    -- Unsuccessful students: below C
    SUM(
        CASE
        WHEN G.Points < 2.00 THEN 1
        ELSE 0
        END
    ) AS UnsuccessfulStudents,

    -- Unsuccessful percentage
    CAST(
        100.0 *
    SUM(
        CASE
        WHEN G.Points < 2.00 THEN 1
        ELSE 0
        END
        )
       /NULLIF(COUNT(G.GradeID), 0)
        AS DECIMAL(5,2)
    ) AS UnsuccessfulPercent

FROM Subjects AS S

    INNER JOIN Courses AS C
    ON S.SubjectID = C.SubjectID
    INNER JOIN CourseOfferings AS O
    ON C.CourseID = O.CourseID
    INNER JOIN AcademicTerms AS A  
    ON O.AcademicTermID = A.AcademicTermID
    INNER JOIN Enrollments AS E
    ON O.CourseOfferingID = E.CourseOfferingID
    LEFT JOIN Grades AS G
    ON E.GradeID = G.GradeID
    INNER JOIN USCBPersons AS U
    ON E.USCBID = U.USCBID

WHERE
    S.Subject IN ('ISAT', 'CSCI', 'MATH')
    AND U.MajorDesc IN ('CSCI', 'ISAT')

GROUP BY
    S.Subject,
    A.AcademicPeriodDesc,
    C.CourseNumber,
    C.CourseTitle,
    C.CourseDesc;
GO


SELECT *
FROM dbo.v6_Course_Completion_Report
ORDER BY
    CASE AcademicPeriodDesc
        WHEN 'Spring 2024' THEN 1
        WHEN 'Summer 2024' THEN 2
        WHEN 'Fall 2024' THEN 3
        WHEN 'Spring 2025' THEN 4
        WHEN 'Summer 2025' THEN 5
        WHEN 'Fall 2025' THEN 6
        WHEN 'Spring 2026' THEN 7
        WHEN 'Summer 2026' THEN 8
        WHEN 'Fall 2026' THEN 9
END,
    Subject,
    CourseNumber;

----- v7_Course_GPA_Bottom_Report (Orignal Query) -----

/*
    The Department of Computer Science often needs to assess the quality of 
    instruction as well as the resources allocated to assist students in classes. 
    To do this, we must know in which classes students require assistance. 
    Determine in which classes students historically received lower grades. 
    For each, display the average point value of the grades earned in the course 
    (i.e., the average GPA of the class). Limit the results to the bottom 5 classes offered by the Department of Computer Science. 
*/
GO
CREATE OR ALTER VIEW dbo.v7_Course_GPA_Bottom_Report 
AS
WITH ClassAverages AS
(
    SELECT TOP (5)
        S.Subject,
        C.CourseID,
        C.CourseNumber,
        C.CourseTitle,
        COUNT(G.GradeID) AS TotalGrades,
        AVG(G.Points) AS CourseAverageGPA

    FROM Subjects AS S
        INNER JOIN Courses AS C
        ON S.SubjectID = C.SubjectID
        INNER JOIN CourseOfferings AS CO
        ON C.CourseID = CO.CourseID
        INNER JOIN Enrollments AS E
        ON CO.CourseOfferingID = E.CourseOfferingID
        INNER JOIN Grades AS G
        ON E.GradeID = G.GradeID

    WHERE S.Subject IN ('CSCI','ISAT')
    GROUP BY
        S.Subject,
        C.CourseID,
        C.CourseNumber,
        C.CourseTitle 
    ORDER BY
        AVG(G.Points) ASC
)
    SELECT
        CA.Subject,
        CA.CourseNumber,
        CA.CourseTitle,
        U.USCBID,
        U.LastName + ', ' + U.FirstName AS Name,
        G.LetterGrade,
        G.Points AS GPA,
        CA.TotalGrades,
        CA.CourseAverageGPA
    FROM ClassAverages AS CA
    INNER JOIN CourseOfferings AS CO
    ON CA.CourseID = CO.CourseID
    INNER JOIN Enrollments AS E
    ON CO.CourseOfferingID = E.CourseOfferingID
    INNER JOIN USCBPersons AS U
    ON E.USCBID = U.USCBID
    INNER JOIN Grades AS G
    ON E.GradeID = G.GradeID;
GO

SELECT *
FROM dbo.v7_Course_GPA_Bottom_Report 
ORDER BY CourseAverageGPA ASC;

----- v8_Classroom_Usage_Report (Orignal Query) -----

/*
    Classrooms at USCB require periodic upgrades and regular maintenance. 
    Prioritization and scheduling of upgrades and maintenance require an understanding of classroom usage though. 

    For each classroom, determine the number of classes taught in it by semester. 
    Limit your results to the past 3 academic years. If no classes were taught in a classroom during a given semester,
    display the number zero (0) (i.e., do not leave it NULL). 
*/

--CREATE VIEW v8_Classroom_Usage_Report
--AS
--    SELECT
--            C.CourseID,
--		    C.CourseTitle,
--            BuildingName,
--            RoomNumber,
--            AcademicPeriodDesc

--    FROM CourseOfferings AS CO
--         INNER JOIN Courses AS C
--         ON CO.CourseID = C.CourseID
--         INNER JOIN CourseLocations AS L
--         ON CO.CourseLocationID = L.CourseLocationID
--         INNER JOIN AcademicTerms AS A
--         ON CO.AcademicTermID = A.AcademicTermID
--    GROUP BY AcademicPeriodDesc,C.CourseID,C.CourseTitle,BuildingName,
--             RoomNumber

--GO

----- v8_Classroom_Usage_Report (Final Query) -----
GO
CREATE OR ALTER VIEW dbo.v8_Classroom_Usage_Report
AS
    SELECT
        BuildingName + ' ' + RoomNumber AS Classroom,
        AcademicPeriodDesc,
            ISNULL(COUNT(CO.CourseOfferingID), 0) AS ClassUsage
    FROM CourseLocations AS L
         CROSS JOIN AcademicTerms AS A
         LEFT JOIN CourseOfferings AS CO
         ON L.CourseLocationID = CO.CourseLocationID
         AND CO.AcademicTermID = A.AcademicTermID 
    WHERE A.AcademicTermID IN ('106', '109','113', '117', '120', '124', '128', '131','135') -- These numbers coincide with (season and year)
    GROUP BY BuildingName + ' ' + RoomNumber, AcademicPeriodDesc
GO

SELECT *
FROM dbo.v8_Classroom_Usage_Report
ORDER BY
    CASE AcademicPeriodDesc
        WHEN 'Spring 2024' THEN 1
        WHEN 'Summer 2024' THEN 2
        WHEN 'Fall 2024' THEN 3
        WHEN 'Spring 2025' THEN 4
        WHEN 'Summer 2025' THEN 5
        WHEN 'Fall 2025' THEN 6
        WHEN 'Spring 2026' THEN 7
        WHEN 'Summer 2026' THEN 8
        WHEN 'Fall 2026' THEN 9
    END,
    Classroom;

----- v9a_Instructor_Teaching_Load_Classes_Report (Orignal Query)   -----
/*
    Dr. Canada is responsible for balancing the instructional 
    workload of those teaching courses in the Department of Computer Science and Mathematics.  
    For each instructor teaching CSCI, ISAT, or MATH courses, determine the number of courses taught by semester. 
    Limit your results to the past 3 academic years.  If no classes were taught during a given semester, 
    display the number zero (0) (i.e., do not leave it NULL). 

    Note: displaying a grand-total value for each instructor, to supplement the individual semester values, 
    is an easy means to add valuable information to this report.   
*/
--CREATE VIEW v9a_Instructor_Teaching_Load_Classes_Report
--AS
--    SELECT
--            Subject,
--            ISNULL(COUNT(CO.CourseOfferingID), 0) AS InstructorTotalClasses  

--    FROM Subjects AS S
--         CROSS JOIN AcademicTerms AS A
--         LEFT JOIN CourseOfferings AS CO
--         ON L.CourseLocationID = CO.CourseLocationID
--         AND CO.AcademicTermID = A.AcademicTermID 
--    WHERE A.AcademicTermID IN ('106', '109','113', '117', '120', '124', '128', '131','135') 
--    GROUP BY BuildingName + ' ' + RoomNumber, AcademicPeriodDesc
--GO



----- v9a_Instructor_Teaching_Load_Classes_Report (Final Query) -----
GO
CREATE OR ALTER VIEW dbo.v9a_Instructor_Teaching_Load_Classes_Report
AS

SELECT  -- determines the three columns
    P.Professor,

    CASE -- determines what appears semester, grand total, and counts the course offering records.
        WHEN GROUPING(A.AcademicPeriodDesc) = 1
        THEN 'Grand Total'
        ELSE A.AcademicPeriodDesc
    END AS AcademicPeriodDesc,

    COUNT(CO.CRN) AS InstructorTotalClasses

FROM -- Gets each instructor's name only once and pulls instructor information from your course offerings table.
(
    SELECT DISTINCT Professor
    FROM [MOCK_COURSE_OFFERINGS ]
    WHERE Subject IN ('ISAT', 'CSCI', 'MATH')
      AND Professor IS NOT NULL
      AND ACADEMIC_PERIOD IN
      (
          SELECT AcademicPeriod
          FROM AcademicTerms
          WHERE AcademicTermID IN
          ('106', '109', '113', '117', '120',
           '124', '128', '131', '135')
      )
) AS P

CROSS JOIN                                      -- 21 instructor and 9 semester get the 9 academic terms & match with instructors 
(
    SELECT AcademicPeriod, AcademicPeriodDesc
    FROM AcademicTerms
    WHERE AcademicTermID IN
    ('106', '109', '113', '117', '120',
     '124', '128', '131', '135')
) AS A

LEFT JOIN [MOCK_COURSE_OFFERINGS ]AS CO
    ON P.Professor = CO.Professor
    AND CO.ACADEMIC_PERIOD = A.AcademicPeriod
    AND CO.Subject IN ('ISAT', 'CSCI', 'MATH')
    AND CO.MEETING_TYPE_DESC = 'Class'

GROUP BY GROUPING SETS -- Group the results and calculate totals
(
    (P.Professor, A.AcademicPeriodDesc),
    (P.Professor)
)
GO

SELECT*
FROM v9a_Instructor_Teaching_Load_Classes_Report
ORDER BY Professor,
    CASE AcademicPeriodDesc
        WHEN 'Spring 2024' THEN 1
        WHEN 'Summer 2024' THEN 2
        WHEN 'Fall 2024' THEN 3
        WHEN 'Spring 2025' THEN 4
        WHEN 'Summer 2025' THEN 5
        WHEN 'Fall 2025' THEN 6
        WHEN 'Spring 2026' THEN 7
        WHEN 'Summer 2026' THEN 8
        WHEN 'Fall 2026' THEN 9
        WHEN 'Grand Total' THEN 10
END


----- v9b_Instructor_Teaching_Load_Students_Report  (Orignal Query) -----
/*
    Dr. Canada is responsible for balancing the instructional workload of those teaching courses in the Department of Computer Science and Mathematics.  
    For each instructor teaching CSCI, ISAT, or MATH courses, determine the number of students taught by semester. 
    Limit your results to the past 3 academic years.  If no classes were taught during a given semester, display the number zero (0) (i.e., do not leave it NULL). 
    Note: displaying a grand-total value for each instructor, to supplement the individual semester values, is an easy means to add valuable information to this report.
*/
GO
CREATE OR ALTER VIEW dbo.v9b_Instructor_Teaching_Load_Classes_Report
AS

SELECT  -- determines the three columns
    P.Professor,

    CASE -- determines what appears semester, grand total, and counts the course offering records.
        WHEN GROUPING(A.AcademicPeriodDesc) = 1
        THEN 'Grand Total'
        ELSE A.AcademicPeriodDesc
    END AS AcademicPeriodDesc,

SUM(ISNULL(CO.Actual_Enrolled, 0)) AS InstructorTotalStudents

FROM -- Gets each instructor's name only once and pulls instructor information from your course offerings table.
(
    SELECT DISTINCT Professor
    FROM [MOCK_COURSE_OFFERINGS ]
    WHERE Subject IN ('ISAT', 'CSCI', 'MATH')
          AND Professor IS NOT NULL
          AND ACADEMIC_PERIOD IN
        (
          SELECT AcademicPeriod
          FROM AcademicTerms
          WHERE AcademicTermID IN
          ('106', '109', '113', '117', '120',
           '124', '128', '131', '135')
      )
) AS P

CROSS JOIN -- 21 instructor and 9 semester get the 9 academic terms & match with instructors 
(
    SELECT AcademicPeriod, AcademicPeriodDesc
    FROM AcademicTerms
    WHERE AcademicTermID IN
    ('106', '109', '113', '117', '120',
     '124', '128', '131', '135')
) AS A

LEFT JOIN [MOCK_COURSE_OFFERINGS ]AS CO
    ON P.Professor = CO.Professor
    AND CO.ACADEMIC_PERIOD = A.AcademicPeriod
    AND CO.Subject IN ('ISAT', 'CSCI', 'MATH')
    AND CO.MEETING_TYPE_DESC = 'Class'

GROUP BY GROUPING SETS -- Group the results and calculate totals
(
    (P.Professor, A.AcademicPeriodDesc),
    (P.Professor)
)
GO

SELECT *
FROM  v9b_Instructor_Teaching_Load_Classes_Report
ORDER BY Professor,
    CASE AcademicPeriodDesc
        WHEN 'Spring 2024' THEN 1
        WHEN 'Summer 2024' THEN 2
        WHEN 'Fall 2024' THEN 3
        WHEN 'Spring 2025' THEN 4
        WHEN 'Summer 2025' THEN 5
        WHEN 'Fall 2025' THEN 6
        WHEN 'Spring 2026' THEN 7
        WHEN 'Summer 2026' THEN 8
        WHEN 'Fall 2026' THEN 9
        WHEN 'Grand Total' THEN 10
END


----- v10_Name_Change_Report (Original Query) -----
/* 
    Members of the USCB community often find themselves in situations where they opt to change their name.
    For example: it is extremely common for a name change to occur when someone gets married or divorced.  
    Identify all members of the USCB community who have changed their name in the past 3 academic years.
    For each, display their current name, their prior name, approximately when the change occurred, and
    whether they are a student, professor or both.
*/
GO
CREATE OR ALTER VIEW dbo.v10_Name_Change_Report  
AS

WITH PersonHistory AS -- finds possible matches by collecting a person's history matching them with student or professor 
(
    SELECT
        U.USCBID,
        U.FirstName,
        U.LastName,
        'Professor' AS ActivityType,
        A.AcademicPeriod
    FROM USCBPersons AS U
    INNER JOIN [MOCK_COURSE_OFFERINGS ] AS O
        ON O.Professor LIKE U.LastName + ', ' + U.FirstName
    INNER JOIN AcademicTerms AS A
        ON O.Academic_Period = A.AcademicPeriod
    WHERE U.Classification = 'Professor' 
    -- all of the above & below looks for people inside 
    -- USCB person who have either professor type & academic period when the person was taught.
    -- Our 'ON','INNER JOIN', & 'LIKE' combined name against the professor name in the course offerings table.
    UNION ALL

    SELECT -- Add student history using our 'UNION ALL' & then repeats the process then combines the results using 'UNION'
        U.USCBID,
        U.FirstName,
        U.LastName,
        'Student' AS ActivityType,
        A.AcademicPeriod
    FROM USCBPersons AS U
    INNER JOIN Enrollments AS E
        ON U.USCBID = E.USCBID
    INNER JOIN AcademicTerms AS A
        ON E.AcademicTermID = A.AcademicTermID
),
PersonSummary AS -- PersonSummary job is to take the detailed activity history from PersonHistory and summarize it for each person.
(
    SELECT
        USCBID,
        FirstName,
        LastName,
        MAX(CASE WHEN ActivityType = 'Professor' THEN 1 ELSE 0 END) AS IsProfessor, -- return yes for 1 the person has either professor or student attached to their name
        MAX(CASE WHEN ActivityType = 'Student' THEN 1 ELSE 0 END) AS IsStudent, -- determine whether someone has ever appeared as a professor or student.
        MIN(AcademicPeriod) AS FirstAppearance,
        MAX(AcademicPeriod) AS LastAppearance
    FROM PersonHistory
    GROUP BY
        USCBID,
        FirstName,
        LastName
),
TermDescriptions AS -- creates a lookup between the academic period and its readable semester name.
(
    SELECT
        AcademicPeriod,
        MAX(AcademicPeriodDesc) AS AcademicPeriodDesc -- retrieves the description for each academic period.
    FROM AcademicTerms
    GROUP BY AcademicPeriod
)
SELECT
    Old.FirstName,
    Old.LastName AS PriorLastName,
    New.LastName AS CurrentLastName,
    CASE                                            -- the labels are attached with earlier last name and laster last name (showing a change had take place)
        WHEN Old.IsProfessor = 1 OR New.IsProfessor = 1
        THEN
            CASE
                WHEN Old.IsStudent = 1 OR New.IsStudent = 1 -- it checks once more for student, professor, or both
                THEN 'Both'
                ELSE 'Professor'
            END
        ELSE 'Student'
    END AS USCBStatus,
    PriorTerm.AcademicPeriodDesc AS LastPriorPeriod, -- Display the prior and current academic periods
    CurrentTerm.AcademicPeriodDesc AS FirstCurrentPeriod
FROM PersonSummary AS Old
INNER JOIN PersonSummary AS New
    ON Old.FirstName = New.FirstName
    AND Old.USCBID <> New.USCBID
    AND Old.LastName <> New.LastName
    AND Old.LastAppearance < New.FirstAppearance
INNER JOIN TermDescriptions AS PriorTerm
    ON Old.LastAppearance = PriorTerm.AcademicPeriod
INNER JOIN TermDescriptions AS CurrentTerm
    ON New.FirstAppearance = CurrentTerm.AcademicPeriod
WHERE
    Old.LastAppearance >= '20:24:08'  
    AND New.FirstAppearance >= '20:24:08'
 GO

select*
from  dbo.v10_Name_Change_Report 



--SELECT DISTINCT 
--    Classification,
--    MajorDesc
--FROM USCBPersons
--ORDER BY Classification, MajorDesc;


