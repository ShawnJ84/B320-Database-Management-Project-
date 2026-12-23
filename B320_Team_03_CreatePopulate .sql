/***********************************************************************************
	Developers: Carey, Autumn & Johnson, Shawn
	Project Manager: Walker, Victoria
	Course: B320
	Semester: Fall 2026
	Assignment: Final Project
***********************************************************************************/


SET NOCOUNT ON

-------------------- Remove Existing Drop Tables -----------------------------------
DROP TABLE IF EXISTS Enrollments
DROP TABLE IF EXISTS CourseOfferings
DROP TABLE IF EXISTS Courses
DROP TABLE IF EXISTS USCBPersons
DROP TABLE IF EXISTS Subjects
DROP TABLE IF EXISTS USCBMajors
DROP TABLE IF EXISTS PreReqs
DROP TABLE IF EXISTS Grades
DROP TABLE IF EXISTS CourseLocations
DROP TABLE IF EXISTS AcademicTerms
DROP TABLE IF EXISTS CourseCredits
GO

-------------------- Create AP Tables -----------------------------------------------

-- create the CourseCredits table

Create Table CourseCredits (
	CreditID INT IDENTITY(1, 1) NOT NULL,
	MinCredits INT,
	MaxCredits INT,

	CONSTRAINT PK_CourseCredits
		PRIMARY KEY (CreditID)
)
GO

-- create the AcademicTerms table

Create Table AcademicTerms (
	AcademicTermID INT IDENTITY(1, 1) NOT NULL,
	AcademicPeriod TIME,
	AcademicPeriodDesc VARCHAR(MAX),
	SubAcademicTerm VARCHAR(50),

		CONSTRAINT PK_AcademicTerms
		PRIMARY KEY (AcademicTermID)
)
GO

-- create the CourseLocations table

Create Table CourseLocations (
	CourseLocationID INT IDENTITY(1, 1) NOT NULL,
	BuildingName VARCHAR(20),
	RoomNumber VARCHAR(15),

	CONSTRAINT PK_CourseLocations
		PRIMARY KEY (CourseLocationID)
)
GO

-- create the Grades table

Create Table Grades (
	GradeID INT IDENTITY(1, 1) NOT NULL,
	LetterGrade VARCHAR(50),
	Points DECIMAL(3, 2),

	CONSTRAINT PK_Grades
		PRIMARY KEY (GradeID)
)
GO

-- create the PreReqs table

Create Table PreReqs (
	PreReqID INT IDENTITY(1, 1) NOT NULL,
	[Course Area Restrictions] VARCHAR(300) NOT NULL,

	CONSTRAINT PK_PreReqs
		PRIMARY KEY (PreReqID),

	CONSTRAINT UQ_PreReqs_CourseAreaRestrictions
		UNIQUE ([Course Area Restrictions])
)
GO

-- create the USCBMajors table

Create Table USCBMajors (
	MajorID INT IDENTITY(1, 1) NOT NULL,
    MajorDesc VARCHAR(200) NOT NULL,

	CONSTRAINT PK_USCBMajors
		PRIMARY KEY (MajorID),

	CONSTRAINT UQ_USCBMajors_MajorDesc
		UNIQUE (MajorDesc)
)
GO

-- create the Subjects table

Create Table Subjects (
	SubjectID INT IDENTITY(1, 1) NOT NULL,
	[Subject] VARCHAR(50),

	CONSTRAINT PK_Subjects
		PRIMARY KEY (SubjectID)
)
GO

-- create the USCBPersons table

Create Table USCBPersons (
	USCBID INT IDENTITY(1, 1) NOT NULL,
	LastName VARCHAR(30),
	FirstName VARCHAR(30),
	Email VARCHAR(200),
	Classification VARCHAR(30),
	MajorDesc VARCHAR(200) NULL,
	PersonStatus VARCHAR(30),

	CONSTRAINT FK_USCBPersons
		PRIMARY KEY (USCBID),

	CONSTRAINT FK_USCBPersons_USCBMajors
	FOREIGN KEY (MajorDesc) REFERENCES USCBMajors(MajorDesc)
)
GO

-- create the Courses table

Create Table Courses (
	CourseID INT IDENTITY(1, 1) NOT NULL,
	CourseNumber VARCHAR(50),
	CourseTitle VARCHAR(MAX),
	CourseDesc VARCHAR(MAX),
	[Course Area Restrictions] VARCHAR(300),
	SubjectID INT NULL,
	CreditID INT NOT NULL,

	CONSTRAINT PK_Courses
		PRIMARY KEY (CourseID),

	CONSTRAINT FK_Courses_PreReqs
		FOREIGN KEY ([Course Area Restrictions]) REFERENCES PreReqs([Course Area Restrictions]),

	CONSTRAINT FK_Courses_Subjects
		FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID),

	CONSTRAINT FK_Courses_CourseCredits
		FOREIGN KEY (CreditID) REFERENCES CourseCredits(CreditID)
)
GO

-- create the CourseOfferings table

Create Table CourseOfferings (
	CourseOfferingID INT IDENTITY(1, 1) NOT NULL,
	Section VARCHAR(20),
	MaxEnrollment INT,
	StartDate DATE,
	EndDate DATE,
	CourseLocationID INT NOT NULL,
	CourseID INT NOT NULL,
	AcademicTermID INT NOT NULL,

	CONSTRAINT PK_CourseOfferings
		PRIMARY KEY (CourseOfferingID),

	CONSTRAINT FK_CourseOfferings_CourseLocations
		FOREIGN KEY (CourseLocationID) REFERENCES CourseLocations(CourseLocationID),

	CONSTRAINT FK_CourseOfferings_Courses
		FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),

	CONSTRAINT FK_CourseOfferings_AcademicTerms
		FOREIGN KEY (AcademicTermID) REFERENCES AcademicTerms(AcademicTermID)
)
GO

-- create the Enrollments table

Create Table Enrollments (
	EnrollmentID INT IDENTITY(1, 1) NOT NULL,
	USCBID INT NOT NULL,
	CourseOfferingID INT NOT NULL,
	AcademicTermID INT NOT NULL,
	GradeID INT,
	
	CONSTRAINT PK_Enrollments
		PRIMARY KEY (EnrollmentID),

	CONSTRAINT FK_Enrollments_USCBPersons
		FOREIGN KEY (USCBID) REFERENCES USCBPersons(USCBID),

	CONSTRAINT FK_Enrollments_CourseOfferings
		FOREIGN KEY (CourseOfferingID) REFERENCES CourseOfferings(CourseOfferingID),

	CONSTRAINT FK_Enrollments_AcademicTerms
		FOREIGN KEY (AcademicTermID) REFERENCES AcademicTerms(AcademicTermID),

	CONSTRAINT FK_Enrollments_Grades
		FOREIGN KEY (GradeID) REFERENCES Grades(GradeID)
)
GO

-------------------- Populate AP Tables ------------------------------------------------------
-- insert the records into each of the tables


---------------- Populate Table: USCBMajors

SET IDENTITY_INSERT USCBMajors ON

INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (1,'EDCI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (2,'MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (3,'SPAN');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (4,'EDEX');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (5,'SOCY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (6,'GLST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (7,'PHYS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (8,'ENGL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (9,'AFAM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (10,'MGSC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (11,'UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (12,'EDFO');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (13,'ISAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (14,'ANTH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (15,'ASTR');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (16,'INTL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (17,'ENGR');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (18,'HIST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (19,'NURS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (20,'MUSC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (21,'ENTR');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (22,'PEDU');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (23,'EDEC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (24,'GEOG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (25,'COMM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (26,'EDRM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (27,'CSXE');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (28,'EDPY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (29,'MART');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (30,'GERM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (31,'MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (32,'HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (33,'IDST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (34,'EDPH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (35,'MATH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (36,'RELG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (37,'SPRT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (38,'POLI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (39,'HRTM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (40,'EDRD');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (41,'MSCI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (42,'LBST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (43,'ARTS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (44,'HPRO');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (45,'ACCT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (46,'EDEL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (47,'STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (48,'FREN');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (49,'PHIL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (50,'PSYC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (51,'CSCI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (52,'PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (53,'HMSV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (54,'ECON');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (55,'EDME');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (56,'CHEM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (57,'BIOL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (58,'BADM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (59,'THEA');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (60,'ARTH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (61,'USC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (62,'MajorDesc');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (63,'MATH, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (65,'HMSV, SOCY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (66,'COMM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (67,'CSCI, ISAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (68,'BIOL, HONS, NURS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (69,'ARTS, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (72,'ENGL, LBST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (73,'HONS, HRTM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (74,'BADM, MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (75,'EDEC, EDEL, EDRD');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (76,'EDCI, EDEC, EDEX');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (77,'ENTR, HONS, HRTM, SPRT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (78,'BADM, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (79,'SPRT, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (80,'ACCT, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (82,'HONS, NURS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (83,'EDCI, EDEC, EDEL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (84,'COMM, ENGL, THEA');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (85,'BADM, MGSC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (86,'EDCI, EDEL, EDPY, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (87,'NURS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (88,'BADM, ENGL, MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (89,'ACCT, BADM, HRTM, MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (90,'HONS, PHYS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (92,'HONS, PSYC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (93,'BIOL, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (95,'EDCI, EDEC, EDEL, EDME, EDPH, EDRD');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (98,'HRTM, INTL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (99,'CSCI, CSXE, HONS, IDST, ISAT, MART');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (102,'HONS, MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (104,'BADM, ECON');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (105,'AFAM, ANTH, HIST, HONS, PSYC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (106,'BADM, ECON, HRTM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (109,'ACCT, BADM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (110,'PHIL, RELG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (111,'BIOL, CHEM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (112,'BIOL, CHEM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (113,'CSCI, MATH, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (115,'HONS, POLI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (116,'ENTR, HPRO, HRTM, NURS, PEDU, PUBH, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (117,'CHEM, PHYS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (118,'HONS, NURS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (121,'CHEM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (123,'MATH, PHYS, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (124,'HMSV, HONS, PSYC, SOCY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (127,'HONS, IDST, MATH, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (128,'EDPH, PEDU, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (129,'EDCI, EDEC, EDEL, EDPH, EDPY, EDRD, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (132,'HMSV, HPRO, PEDU, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (133,'HPRO, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (134,'HONS, SPAN');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (135,'BIOL, PSYC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (136,'LBST, PHIL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (137,'PSYC, RELG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (139,'EDCI, EDEC, EDEX, EDPY, EDRD, EDRM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (140,'COMM, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (142,'BIOL, HONS, PHYS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (144,'BADM, HONS, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (145,'BADM, ENTR, HRTM, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (146,'ANTH, IDST, RELG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (148,'HONS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (149,'HMSV, PSYC, PUBH, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (150,'HMSV, HONS, PSYC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (151,'GLST, HONS, NURS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (154,'CSCI, CSXE');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (155,'EDCI, EDEC, EDEL, EDME, EDPH, EDRD, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (156,'HONS, MATH, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (157,'BIOL, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (159,'HPRO, NURS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (162,'ENGL, IDST, THEA');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (164,'HONS, SOCY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (165,'HONS, HPRO, NURS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (166,'EDEC, EDEL, EDRD, ENGL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (169,'COMM, SOCY');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (170,'HMSV, HONS, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (171,'ENGL, HONS, IDST, LBST, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (172,'BADM, HONS, MGMT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (173,'HONS, HPRO, HRTM, PEDU, PSYC, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (174,'CSCI, HONS, ISAT, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (175,'EDEC, EDRD');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (176,'ANTH, HIST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (177,'PEDU, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (178,'EDEC, EDEL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (179,'BIOL, EDCI, EDEC, EDEL, EDME, EDRD, ENGL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (181,'ARTH, ARTS, MART');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (182,'EDCI, EDEC, EDEL, EDEX, EDFO, EDME, EDPY, HMSV, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (183,'ENGL, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (185,'HONS, HRTM, IDST, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (186,'CSCI, ENGL, HONS, IDST, LBST, PEDU');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (189,'ENGL, HONS, THEA');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (193,'CSCI, MGMT, MGSC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (195,'ACCT, BADM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (196,'HIST, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (197,'EDCI, EDME, EDRD, ENGL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (200,'HIST, SPAN');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (201,'HMSV, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (203,'ACCT, HONS, HRTM');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (205,'EDCI, EDEC, EDRD');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (208,'GERM, HONS, SPAN');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (209,'BADM, ENTR, HONS, MGMT, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (210,'COMM, EDCI, EDRD, ENGL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (211,'EDCI, PEDU, SPRT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (213,'BIOL, HONS, MSCI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (214,'CSCI, CSXE, ENGR');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (215,'IDST, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (216,'EDCI, EDEC, EDEL, EDFO, EDPH, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (217,'HONS, HPRO, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (218,'ACCT, BADM, MGSC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (220,'ENGL, HONS, IDST, THEA');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (221,'BIOL, GLST, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (222,'EDCI, EDEC, EDEL, EDME');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (223,'HMSV, HONS, PSYC, SOCY, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (226,'EDCI, EDEC');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (231,'BADM, HPRO, PUBH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (232,'EDCI, EDME, MATH, STAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (233,'BADM, HONS, MGMT, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (235,'HIST, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (238,'ARTS, CSCI, HONS, MART');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (239,'AFAM, ANTH');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (241,'IDST, PHIL');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (243,'HRTM, SPRT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (244,'ACCT, BADM, HONS, MGMT, MGSC, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (245,'EDPH, PEDU');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (248,'HMSV, PSYC, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (250,'BIOL, HONS, MSCI, PHYS, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (251,'MGMT, MKTG');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (252,'EDEC, EDEL, EDRD, ENGL, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (255,'EDCI, ENGL, LBST');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (257,'AFAM, HMSV, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (258,'BIOL, MSCI');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (259,'CSCI, HONS, ISAT');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (260,'EDCI, EDEC, EDEL, EDFO, EDPY, EDRD, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (261,'FREN, GLST, HONS, INTL, SPAN, UNIV');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (262,'BADM, COMM, HONS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (263,'ASTR, MATH, PHYS');
INSERT INTO USCBMajors(MajorID,MajorDesc) VALUES (264,'EDPH, HPRO, NURS, PUBH');

SET IDENTITY_INSERT USCBMajors OFF

------------------ Populate Table: CourseCredits
INSERT INTO CourseCredits
(
	MinCredits,
	MaxCredits
)
SELECT DISTINCT
	[Minimum_Credit] AS MinCredits,
	[Maximum_Credit] AS MaxCredits
FROM [MOCK_COURSE_CATALOG ]

------------------ Populate Table: AcademicTerms
INSERT INTO AcademicTerms
(    
	AcademicPeriod,
	AcademicPeriodDesc,	
	SubAcademicTerm
)
SELECT DISTINCT
	ACADEMIC_PERIOD AS AcademicPeriod,	   
	ACADEMIC_PERIOD_DESC AS AcademicPeriodDesc,	   
	Sub_Academic_Term AS SubAcademicTerm
FROM [MOCK_COURSE_OFFERINGS ]

------------------ Populate Table: CourseLocations
INSERT INTO CourseLocations
(
	BuildingName,
	RoomNumber
)
SELECT DISTINCT
	Building AS BuildingName,
	Room AS RoomNumber
FROM [MOCK_COURSE_OFFERINGS ]

------------------ Populate Table: Grades
SET IDENTITY_INSERT Grades ON

INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (1,'A+',4);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (2,'B+',3.5);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (3,'B',3);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (4,'C+',2.5);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (5,'C',2);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (6,'D+',1.5);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (7,'D',1);
INSERT INTO Grades(GradeID,LetterGrade,Points) VALUES (8,'F',0);

SET IDENTITY_INSERT Grades OFF

------------------ Populate Table: Subjects 
INSERT INTO Subjects
(
	Subject
)
SELECT DISTINCT Subject
FROM [MOCK_COURSE_OFFERINGS ]

------------------ Populate Table: PreReqs
SET IDENTITY_INSERT PreReqs ON

INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (1,'BFT ACCT B225 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (2,'BFT ACCT B226 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (3,'BFT ACCT B226 w/C required');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (4,'BFT ACCT B426 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (5,'BFT ACCT B429 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (6,'BFT ACCT B437 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (7,'BFT ACCT B485 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (8,'BFT ARTH B105/B106 Combo');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (9,'BFT ARTH B315 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (10,'BFT ARTH B320 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (11,'BFT ARTH B355 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (12,'BFT ARTS B107 prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (13,'BFT ARTS B112 prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (14,'BFT ARTS B233 prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (15,'BFT ARTS B246 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (16,'BFT ARTS B310 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (17,'BFT ARTS B311 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (18,'BFT ARTS B315 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (19,'BFT ARTS B316 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (20,'BFT ARTS B320 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (21,'BFT ARTS B321 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (22,'BFT ARTS B325 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (23,'BFT ARTS B326 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (24,'BFT ARTS B330 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (25,'BFT ARTS B331 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (26,'BFT ARTS B363 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (27,'BFT ARTS B370 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (28,'BFT ARTS B390 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (29,'BFT ARTS B410 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (30,'BFT ARTS B411 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (31,'BFT ARTS B412 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (32,'BFT ARTS B415 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (33,'BFT ARTS B416 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (34,'BFT ARTS B417 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (35,'BFT ARTS B420 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (36,'BFT ARTS B427 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (37,'BFT ARTS B430 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (38,'BFT ARTS B431 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (39,'BFT ARTS B445 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (40,'BFT ARTS B463 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (41,'BFT ARTS B464 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (42,'BFT ARTS B465 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (43,'BFT ARTS Upper Level Prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (44,'BFT ASTR B111 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (45,'BFT ASTR B211 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (46,'BFT BADM B310 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (47,'BFT BADM B363 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (48,'BFT BADM B380 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (49,'BFT BADM B383 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (50,'BFT BADM B396 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (51,'BFT BADM B429 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (52,'BFT BIOL B230 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (53,'BFT BIOL B234 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (54,'BFT BIOL B244 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (55,'BFT BIOL B270L pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (56,'BFT BIOL B295 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (57,'BFT BIOL B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (58,'BFT BIOL B302 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (59,'BFT BIOL B302L pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (60,'BFT BIOL B303 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (61,'BFT BIOL B405L pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (62,'BFT BIOL B431 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (63,'BFT BIOL B431L Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (64,'BFT BIOL B438L Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (65,'BFT BIOL B440 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (66,'BFT BIOL B441 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (67,'BFT BIOL B461L Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (68,'BFT BIOL B495');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (69,'BFT BIOL UPPER LEVEL');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (70,'BFT CHEM B106 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (71,'BFT CHEM B109 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (72,'BFT CHEM B111 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (73,'BFT CHEM B112 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (74,'BFT CHEM B321 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (75,'BFT CHEM B331L Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (76,'BFT CHEM B332L Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (77,'BFT CHEM B333 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (78,'BFT CHEM B334 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (79,'BFT CHEM B450 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (80,'BFT CHEM B45L pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (81,'BFT COMM B210 pre-req; BFT ENGL B101/102 combo prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (82,'BFT COMM B216 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (83,'BFT COMM B225 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (84,'BFT COMM B250 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (85,'BFT COMM B325 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (86,'BFT COMM B328 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (87,'BFT COMM B389 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (88,'BFT COMM B401 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (89,'BFT COMM B403 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (90,'BFT COMM B405 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (91,'BFT CSCI B145 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (92,'BFT CSCI B146 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (93,'BFT CSCI B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (94,'BFT CSCI B202 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (95,'BFT CSCI B207 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (96,'BFT CSCI B211 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (97,'BFT CSCI B212 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (98,'BFT CSCI B240 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (99,'BFT CSCI B250 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (100,'BFT CSCI B255 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (101,'BFT CSCI B265 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (102,'BFT CSCI B280 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (103,'BFT CSCI B317 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (104,'BFT CSCI B320 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (105,'BFT CSCI B321 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (106,'BFT CSCI B350 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (107,'BFT CSCI B360 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (108,'BFT CSCI B365 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (109,'BFT CSCI B401 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (110,'BFT CSCI B416 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (111,'BFT CSCI B419 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (112,'BFT CSCI B420 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (113,'BFT CSCI B422 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (114,'BFT CSCI B437 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (115,'BFT CSCI B450');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (116,'BFT CSCI B450 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (117,'BFT CSCI B466 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (118,'BFT CSCI B469 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (119,'BFT CSCI B470 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (120,'BFT CSCI B501 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (121,'BFT CSCI B502 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (122,'BFT CSCI B514 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (123,'BFT CSCI B518 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (124,'BFT CSCI B520 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (125,'BFT CSCI B522 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (126,'BFT CSCI B550 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (127,'BFT CSCI B563 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (128,'BFT CSCI B566 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (129,'BFT CSCI B569 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (130,'BFT CSCI B570 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (131,'BFT CSCI B601 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (132,'BFT CSCI B622 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (133,'BFT CSXE B200 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (134,'BFT CSXE B211 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (135,'BFT CSXE B260 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (136,'BFT ECON B221 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (137,'BFT ECON B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (138,'BFT ECON B303 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (139,'BFT ECON B311 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (140,'BFT ECON B330 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (141,'BFT ECON B364 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (142,'BFT ECON B406 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (143,'BFT EDCI B110 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (144,'BFT EDCI B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (145,'BFT EDCI B243 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (146,'BFT EDCI B320 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (147,'BFT EDCI B322 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (148,'BFT EDEC B340 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (149,'BFT EDEC B342 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (150,'BFT EDEC B345 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (151,'BFT EDEC B435 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (152,'BFT EDEC B436 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (153,'BFT EDEC B437');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (154,'BFT EDEC B438 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (155,'BFT EDEC B444 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (156,'BFT EDEL B320 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (157,'BFT EDEL B434 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (158,'BFT EDEX B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (159,'BFT EDME B430 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (160,'BFT EDME B430P pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (161,'BFT EDPH B231 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (162,'BFT EDPY B335 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (163,'BFT EDRD B318 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (164,'BFT EDRD B319 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (165,'BFT EDRD B419 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (166,'BFT EDRD B420P pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (167,'BFT EDRD B430P pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (168,'BFT ENGL 300 400 level pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (169,'BFT ENGL B101/102 combo prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (170,'BFT ENGL B102 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (171,'BFT ENGL B105 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (172,'BFT ENGL B211 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (173,'BFT ENGL B215 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (174,'BFT ENGL B244 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (175,'BFT ENGL B250 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (176,'BFT ENGL B262 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (177,'BFT ENGL B263 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (178,'BFT ENGL B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (179,'BFT ENGL B311 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (180,'BFT ENGL B322 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (181,'BFT ENGL B372 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (182,'BFT ENGL B422 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (183,'BFT ENGL B469 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (184,'BFT ENGL B470 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (185,'BFT ENGL B480 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (186,'BFT ENGL B481 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (187,'BFT ENGL B482 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (188,'BFT ENGL B483 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (189,'BFT ENTR B450 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (190,'BFT ENTR B499 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (191,'BFT FREN B102 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (192,'BFT FREN B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (193,'BFT FREN B202 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (194,'BFT FREN B295 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (195,'BFT FREN B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (196,'BFT FREN B302 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (197,'BFT FREN B316 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (198,'BFT GERM B102 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (199,'BFT History upper level pre-re');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (200,'BFT HMSV B180 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (201,'BFT HMSV B190 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (202,'BFT HMSV B280 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (203,'BFT HMSV B282 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (204,'BFT HMSV B290 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (205,'BFT HMSV B298 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (206,'BFT HMSV B300 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (207,'BFT HMSV B302 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (208,'BFT HMSV B400 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (209,'BFT HMSV B402 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (210,'BFT HMSV B490 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (211,'BFT HMSV/PSYC/SOCY B403 Pre-Re');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (212,'BFT HPRO B300 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (213,'BFT HPRO B315 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (214,'BFT HPRO B320 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (215,'BFT HPRO B321 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (216,'BFT HPRO B323 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (217,'BFT HPRO B330 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (218,'BFT HPRO B340 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (219,'BFT HPRO B360 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (220,'BFT HPRO B370 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (221,'BFT HPRO B380 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (222,'BFT HPRO B390 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (223,'BFT HPRO B401 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (224,'BFT HPRO B410 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (225,'BFT HPRO B420 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (226,'BFT HPRO B450 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (227,'BFT HPRO B460 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (228,'BFT HPRO B461 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (229,'BFT HPRO B480 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (230,'BFT HPRO B490 prereq');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (231,'BFT HRTM B221 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (232,'BFT HRTM B222 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (233,'BFT HRTM B320 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (234,'BFT HRTM B451 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (235,'BFT HRTM B485 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (236,'BFT HSMV B368 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (237,'BFT IDST B297 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (238,'BFT IDSTPHIL B316 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (239,'BFT ISAT B318 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (240,'BFT ISAT B455 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (241,'BFT LBST B250 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (242,'BFT LBST B260 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (243,'BFT LBST B305 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (244,'BFT LBST B352 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (245,'BFT LBST B405 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (246,'BFT LBST B439 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (247,'BFT MART B145 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (248,'BFT MART B210 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (249,'BFT MART B250 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (250,'BFT MART B281 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (251,'BFT MART B310 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (252,'BFT MART B311 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (253,'BFT MART B345 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (254,'BFT MART B346 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (255,'BFT MART B350 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (256,'BFT MART B375 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (257,'BFT MART B380 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (258,'BFT MART B381 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (259,'BFT MART B385 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (260,'BFT MART B410 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (261,'BFT MART B479 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (262,'BFT MART B481 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (263,'BFT MART B499 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (264,'BFT MATH B101 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (265,'BFT MATH B111 w/C required');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (266,'BFT MATH B115 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (267,'BFT MATH B122 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (268,'BFT MATH B141 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (269,'BFT MATH B142 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (270,'BFT MATH B170 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (271,'BFT MATH B172 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (272,'BFT MATH B174 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (273,'BFT MATH B221 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (274,'BFT MATH B222 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (275,'BFT MATH B230 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (276,'BFT MATH B240 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (277,'BFT MATH B242 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (278,'BFT MATH B280 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (279,'BFT MATH B300 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (280,'BFT MATH B331 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (281,'BFT MATH B401 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (282,'BFT MATH B410 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (283,'BFT MATH B411 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (284,'BFT MATH B419 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (285,'BFT MATH B427 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (286,'BFT MATH B450 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (287,'BFT MATH B451 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (288,'BFT MATH B452 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (289,'BFT MATH B460 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (290,'BFT MATH B499 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (291,'BFT MGMT B371 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (292,'BFT MGMT B374 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (293,'BFT MGMT B376 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (294,'BFT MGMT B380 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (295,'BFT MGMT B401 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (296,'BFT MGMT B403 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (297,'BFT MGMT B404 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (298,'BFT MGMT B405 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (299,'BFT MGMT B473 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (300,'BFT MGMT B474 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (301,'BFT MGMT B475 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (302,'BFT MGMT B476 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (303,'BFT MGMT B477 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (304,'BFT MGMT B478 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (305,'BFT MGMT B488 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (306,'BFT MGMT B498 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (307,'BFT MGSC B390 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (308,'BFT MKTG B350 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (309,'BFT MKTG B352 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (310,'BFT MKTG B453 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (311,'BFT MKTG B454 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (312,'BFT MKTG B455 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (313,'BFT MKTG B457 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (314,'BFT MKTG B465 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (315,'BFT MKTG B474 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (316,'BFT MSCI B311 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (317,'BFT NURS B101 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (318,'BFT NURS B200 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (319,'BFT NURS B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (320,'BFT NURS B202C pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (321,'BFT NURS B220 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (322,'BFT NURS B303 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (323,'BFT NURS B305 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (324,'BFT NURS B320 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (325,'BFT NURS B325 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (326,'BFT NURS B326 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (327,'BFT NURS B326C Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (328,'BFT NURS B330 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (329,'BFT NURS B335 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (330,'BFT NURS B341 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (331,'BFT NURS B350 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (332,'BFT NURS B356 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (333,'BFT NURS B358 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (334,'BFT NURS B360 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (335,'BFT NURS B360C Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (336,'BFT NURS B395 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (337,'BFT NURS B401 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (338,'BFT NURS B405 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (339,'BFT NURS B410 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (340,'BFT NURS B412 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (341,'BFT NURS B415 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (342,'BFT NURS B416 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (343,'BFT NURS B418 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (344,'BFT NURS B420 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (345,'BFT NURS B422C Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (346,'BFT NURS B424 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (347,'BFT NURS B425 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (348,'BFT NURS B425C Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (349,'BFT NURS B426 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (350,'BFT NURS B430C Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (351,'BFT NURS B435 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (352,'BFT NURS B441 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (353,'BFT NURS B450 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (354,'BFT NURS B499 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (355,'BFT PEDU B106 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (356,'BFT PHIL B397 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (357,'BFT PHYS B101L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (358,'BFT PHYS B102 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (359,'BFT PHYS B102L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (360,'BFT PHYS B201L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (361,'BFT PHYS B202');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (362,'BFT PHYS B202L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (363,'BFT PHYS B211 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (364,'BFT PHYS B211L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (365,'BFT PHYS B212 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (366,'BFT PHYS B212L');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (367,'BFT PSYC B101 required');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (368,'BFT PSYC B200 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (369,'BFT PSYC B203 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (370,'BFT PSYC B321 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (371,'BFT PSYC B368 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (372,'BFT PSYC B380 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (373,'BFT PSYC B401 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (374,'BFT PSYC B404 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (375,'BFT PSYC B411 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (376,'BFT PSYC B413 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (377,'BFT PSYC B425 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (378,'BFT PSYC B441 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (379,'BFT PSYC B462 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (380,'BFT PSYC B465 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (381,'BFT PSYC B494 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (382,'BFT PUBH B303 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (383,'BFT PUBH B321 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (384,'BFT PUBH B322 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (385,'BFT PUBH B325 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (386,'BFT PUBH B326 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (387,'BFT PUBH B328 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (388,'BFT PUBH B399 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (389,'BFT PUBH B423 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (390,'BFT PUBH B431 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (391,'BFT PUBH B432 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (392,'BFT PUBH B499 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (393,'BFT SOCY B314 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (394,'BFT SOCY B352 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (395,'BFT SOCY B356 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (396,'BFT SOCY B358 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (397,'BFT SOCY B368 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (398,'BFT SOCY B378 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (399,'BFT SOCY B495 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (400,'BFT SOCY B496 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (401,'BFT SOCY B497 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (402,'BFT SOCY B498 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (403,'BFT SPAN B102 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (404,'BFT SPAN B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (405,'BFT SPAN B202 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (406,'BFT SPAN B301 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (407,'BFT SPAN B302 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (408,'BFT SPAN B404 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (409,'BFT SPAN B405 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (410,'BFT SPAN B406 pe-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (411,'BFT SPAN B407 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (412,'BFT SPAN B417 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (413,'BFT SPAN B499 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (414,'BFT SPRT B325 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (415,'BFT SPRT B385 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (416,'BFT SPRT B440 Prerequisite');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (417,'BFT SPRT B498 Pre-Req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (418,'BFT STAT B201 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (419,'BFT STAT B202 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (420,'BFT STAT B210 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (421,'BFT STAT B240 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (422,'BFT STAT B340 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (423,'BFT THEA B333 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (424,'BFT THEA B370 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (425,'BFT THEA B382 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (426,'BFT THEA B430 pre-req');
INSERT INTO PreReqs(PreReqID,[Course Area Restrictions]) VALUES (427,'BFT UNIV B203 Prerequisite');

SET IDENTITY_INSERT PreReqs OFF

----------------------- Populate Table: USCBPersons
SET IDENTITY_INSERT USCBPersons ON

INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (1,'Anderson','James','ANDERSONJ@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (2,'Carter','Emily','CARTERE@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (3,'Thompson','Michael','THOMPSONM@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (4,'Martinez','Olivia','MARTINEZO@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (5,'Wilson','Daniel','WILSOND@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (6,'Johnson','Sophia','JOHNSONS@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (7,'Brown','Matthew','BROWNM@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (8,'Davis','Isabella','DAVISI@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (9,'Louis','Shawn','LOUISS@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (10,'Miller','Christopher','MILLERC@email.uscb.edu','Incoming Students','ISAT','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (11,'Robinson','Ava','ROBINSONA@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (12,'Garcia','Joshua','GARCIAJ@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (13,'Rodriguez','Mia','RODRIGUEZM@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (14,'Lewis','Andrew','LEWISA@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (15,'Walker','Charlotte','WALKERC@email.uscb.edu','1st Year','ISAT','Transfer');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (16,'Hall','Ryan','HALLR@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (17,'Young','Amelia','YOUNGA@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (18,'Allen','David','ALLEND@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (19,'King','Harper','KINGH@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (20,'Wright','Nicholas','WRIGHTN@email.uscb.edu','1st Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (21,'Scott','Evelyn','SCOTTE@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (22,'Green','Brandon','GREENB@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (23,'Baker','Abigail','BAKERA@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (24,'Adams','Tyler','ADAMST@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (25,'Nelson','Elizabeth','NELSONE@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (26,'Hill','Jacob','HILLJ@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (27,'Mitchell','Grace','MITCHELLG@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (28,'Perez','Anthony','PEREZA@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (29,'Roberts','Lily','ROBERTSL@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (30,'Turner','Samuel','TURNERS@email.uscb.edu','2nd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (31,'Phillips','Ella','PHILLIPSE@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (32,'Campbell','Nathan','CAMPBELLN@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (33,'Parker','Chloe','PARKERC@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (34,'Evans','Jonathan','EVANSJ@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (35,'Edwards','Madison','EDWARDSM@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (36,'Collins','Alexander','COLLINSA@email.uscb.edu','3rd Year','ISAT','Expelled');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (37,'Stewart','Victoria','STEWARTV@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (38,'Morris','Benjamin','MORRISB@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (39,'Rogers','Scarlett','ROGERSS@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (40,'Reed','Dylan','REEDD@email.uscb.edu','3rd Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (41,'Cook','Aria','COOKA@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (42,'Morgan','Ethan','MORGANE@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (43,'Bell','Zoey','BELLZ@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (44,'Murphy','Gabriel','MURPHYG@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (45,'Bailey','Hannah','BAILEYH@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (46,'Stark','Tony','STARKT@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (47,'Cooper','Layla','COOPERL@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (48,'Richardson','Kevin','RICHARDSONK@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (49,'Cox','Nora','COXN@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (50,'Howard','Justin','HOWARDJ@email.uscb.edu','4th Year','ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (51,'Ward','Stella','WARDS@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (52,'Torres','Aaron','TORRESA@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (53,'Peterson','Penelope','PETERSONP@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (54,'Gray','Jason','GRAYJ@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (55,'Ramirez','Riley','RAMIREZR@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (56,'James','Thomas','JAMEST@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (57,'Watson','Audrey','WATSONA@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (58,'Brooks','Robert','BROOKSR@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (59,'Kelly','Claire','KELLYC@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (60,'Sanders','Charles','SANDERSC@email.uscb.edu','Alumni','ISAT','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (61,'Bennett','Noah','BENNETTN@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (62,'Foster','Emma','FOSTERE@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (63,'Hughes','Liam','HUGHESL@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (64,'Brooks','Sofia','BROOKSS@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (65,'Powell','Mason','POWELLM@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (66,'Long','Grace','LONGG@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (67,'Patterson','Logan','PATTERSONL@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (68,'Henderson','Natalie','HENDERSONN@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (69,'Coleman','Lucas','COLEMANL@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (70,'Jenkins','Samantha','JENKINSS@email.uscb.edu','Incoming Students','CSCI','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (71,'Perry','Owen','PERRYO@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (72,'Russell','Brooklyn','RUSSELLB@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (73,'Sullivan','Caleb','SULLIVANC@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (74,'Butler','Addison','BUTLERA@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (75,'Barnes','Isaac','BARNESI@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (76,'Fisher','Savannah','FISHERS@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (77,'Harrison','Luke','HARRISONL@email.uscb.edu','1st Year','CSCI','Transfer');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (78,'Gibson','Allison','GIBSONA@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (79,'McDonald','Henry','MCDONALDH@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (80,'Cruz','Avery','CRUZA@email.uscb.edu','1st Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (81,'Marshall','Jack','MARSHALLJ@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (82,'Ortiz','Gabriella','ORTIZG@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (83,'Gomez','Wyatt','GOMEZW@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (84,'Murray','Hailey','MURRAYH@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (85,'Freeman','Sebastian','FREEMANS@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (86,'Wells','Paisley','WELLSP@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (87,'Webb','Julian','WEBBJ@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (88,'Simpson','Mackenzie','SIMPSONM@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (89,'Stevens','Levi','STEVENSL@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (90,'Tucker','Peyton','TUCKERP@email.uscb.edu','2nd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (91,'Porter','Isaiah','PORTERI@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (92,'Hunter','Kennedy','HUNTERK@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (93,'Hicks','Cameron','HICKSC@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (94,'Crawford','Skylar','CRAWFORDS@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (95,'Henry','Adrian','HENRYA@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (96,'Boyd','Ellie','BOYDE@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (97,'Mason','Miles','MASONM@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (98,'Morales','Lucy','MORALESL@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (99,'Kennedy','Dominic','KENNEDYD@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (100,'Warren','Naomi','WARRENN@email.uscb.edu','3rd Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (101,'Dixon','Eli','DIXONE@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (102,'Ramos','Autumn','RAMOSA@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (103,'Reyes','Connor','REYESC@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (104,'Burns','Ruby','BURNSR@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (105,'Gordon','Carson','GORDONC@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (106,'Shaw','Serenity','SHAWS@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (107,'Holmes','Jeremiah','HOLMESJ@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (108,'Rice','Eva','RICEE@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (109,'Robertson','Parker','ROBERTSONP@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (110,'Hunt','Sadie','HUNTS@email.uscb.edu','4th Year','CSCI','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (111,'Black','Easton','BLACKE@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (112,'Daniels','Maria','DANIELSM@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (113,'Palmer','Colton','PALMERC@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (114,'Mills','Jasmine','MILLSJ@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (115,'Nichols','Austin','NICHOLSA@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (116,'Grant','Delilah','GRANTD@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (117,'Knight','Xavier','KNIGHTX@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (118,'Ferguson','Quinn','FERGUSONQ@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (119,'Rose','Jordan','ROSEJ@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (120,'Stone','Melanie','STONEM@email.uscb.edu','Alumni','CSCI','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (121,'Avery','Amir','AVERYA@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (122,'Benson','Brianna','BENSONB@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (123,'Conner','Carter','CONNERC@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (124,'Dawson','Diana','DAWSOND@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (125,'Estrada','Elliot','ESTRADAE@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (126,'Franco','Faith','FRANCOF@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (127,'Gaines','George','GAINESG@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (128,'Hampton','Hope','HAMPTONH@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (129,'Ibarra','Ian','IBARRAI@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (130,'Jarvis','Jocelyn','JARVISJ@email.uscb.edu','Incoming Students','PSYC','Incoming');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (131,'Kendrick','Kai','KENDRICKK@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (132,'Larsen','Leah','LARSENL@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (133,'Maldonado','Malcolm','MALDONADOM@email.uscb.edu','1st Year','PSYC','Transfer');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (134,'Norris','Nina','NORRISN@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (135,'Olsen','Oscar','OLSENO@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (136,'Pacheco','Paige','PACHECOP@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (137,'Ramsey','Quentin','RAMSEYQ@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (138,'Santos','Rebecca','SANTOSR@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (139,'Talbot','Simon','TALBOTS@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (140,'Upton','Trinity','UPTONT@email.uscb.edu','1st Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (141,'Vargas','Uriel','VARGASU@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (142,'Wilkins','Vanessa','WILKINSV@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (143,'Yates','Warren','YATESW@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (144,'Zuniga','Xander','ZUNIGAX@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (145,'Archer','Yara','ARCHERY@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (146,'Brock','Zachary','BROCKZ@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (147,'Cortez','Alana','CORTEZA@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (148,'Dunlap','Bryce','DUNLAPB@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (149,'Espinoza','Camila','ESPINOZAC@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (150,'Farrell','Derek','FARRELLD@email.uscb.edu','2nd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (151,'Garrett','Elena','GARRETTE@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (152,'Hensley','Felix','HENSLEYF@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (153,'Ives','Gemma','IVESG@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (154,'Jensen','Hugo','JENSENH@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (155,'Kaufman','Iris','KAUFMANI@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (156,'Lloyd','Jared','LLOYDJ@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (157,'Meyers','Kiara','MEYERSK@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (158,'Navarro','Leon','NAVARROL@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (159,'O''Neal','Marina','O''NEALM@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (160,'Parsons','Nico','PARSONSN@email.uscb.edu','3rd Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (161,'Rivers','Ophelia','RIVERSO@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (162,'Sampson','Preston','SAMPSONP@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (163,'Trujillo','Rafael','TRUJILLOR@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (164,'Valentine','Selena','VALENTINES@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (165,'Wilcox','Tobias','WILCOXT@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (166,'Youngblood','Vivian','YOUNGBLOODV@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (167,'Zimmer','Waylon','ZIMMERW@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (168,'Blevins','Zara','BLEVINSZ@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (169,'Crosby','Antonio','CROSBYA@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (170,'Daugherty','Bianca','DAUGHERTYB@email.uscb.edu','4th Year','PSYC','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (171,'Frye','Damian','FRYED@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (172,'Gentry','Esme','GENTRYE@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (173,'Hodge','Francisco','HODGEF@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (174,'Kirkland','Hope','KIRKLANDH@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (175,'Maddox','Ivan','MADDOXI@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (176,'Nielsen','Juliette','NIELSENJ@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (177,'Pruitt','Kendall','PRUITTK@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (178,'Riddle','Lucian','RIDDLEL@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (179,'Stanton','Monica','STANTONM@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (180,'Tate','Ronan','TATER@email.uscb.edu','Alumni','PSYC','Graduated');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (181,'Abbott','Amy E.','amya@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (182,'Abraham','Agnieszka Z.','agnieszkaa@uscb.edu','Professor','MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (183,'Abraham','Anton','antona@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (184,'Achico','Karen A.','karena@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (185,'Ackerman','Robert J.','roberta@uscb.edu','Professor','HMSV, SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (186,'Adams','Ann-Marie','annmariea@uscb.edu','Professor','COMM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (187,'Ahmed','Kishwar','kishwara@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (188,'Albanese','Debra L.','debraa@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (189,'Albro','Alyssa','alyssaa@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (190,'Alvarez','Beda E.','bedaa@uscb.edu','Professor','BIOL, HONS, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (191,'Amsden','Juli','julia@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (192,'Angell','Eliot J.','eliota@uscb.edu','Professor','ARTS, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (193,'Aranda','Blanca','blancaa@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (194,'Armola','Rochelle R.','rochellea@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (195,'Arnold','Samuel E.','samuela@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (196,'Aspinwall-Winter','Duncan G.','duncana@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (197,'Bamford','Melissa J.','melissab@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (198,'Banbury','Andrea A.','andreab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (199,'Barberio','Janae','janaeb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (200,'Barnes Mcclure','Emma M.','emmab@uscb.edu','Professor','ARTS, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (201,'Barnes','Emma M.','emmab@uscb.edu','Professor','ARTS, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (202,'Barnes','Michelle L.','michelleb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (203,'Barnes','Mollie E.','mollieb@uscb.edu','Professor','ENGL, LBST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (204,'Barnett','Andrietta W.','andriettab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (205,'Barry','Margaret V.','margaretb@uscb.edu','Professor','EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (206,'Barth','Sean M.','seanb@uscb.edu','Professor','HONS, HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (207,'Bartlett','Diane H.','dianeb@uscb.edu','Professor','BADM, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (208,'Bartoletta','Joseph J.','josephb@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (209,'Barton','Alison W.','alisonb@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (210,'Barton','Charles R.','charlesb@uscb.edu','Professor','POLI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (211,'Bassett','Cynthia L.','cynthiab@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (212,'Batey','Jacqueline J.','jacquelineb@uscb.edu','Professor','EDCI, EDEC, EDEX',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (213,'Beach','Rachel A.','rachelb@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (214,'Beachkofsky','Sarah L.','sarahb@uscb.edu','Professor','ENTR, HONS, HRTM, SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (215,'Beall','Christina','christinab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (216,'Beasley','Fred M.','fredb@uscb.edu','Professor','BADM, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (217,'Beauchamp','Chad L.','chadb@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (218,'Beck','Charlotte H.','charlotteb@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (219,'Beck-Ungvarsky','Colleen','colleenb@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (220,'Becker','Howard S.','howardb@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (221,'Becker','Shawn K.','shawnb@uscb.edu','Professor','SPRT, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (222,'Bell','Camoosha','camooshab@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (223,'Benn','Valerie J.','valerieb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (224,'Berg','Marsha G.','marshab@uscb.edu','Professor','ACCT, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (225,'Berrigan','Grace P.','graceb@uscb.edu','Professor','BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (226,'Berrios','Kayla C.','kaylab@uscb.edu','Professor','HONS, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (227,'Bessent','Laura M.','laurab@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (228,'Betris','Terri A.','terrib@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (229,'Beverung','Susan E.','susanb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (230,'Biddell','Melba M.','melbab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (231,'Bishop','Whitney','whitneyb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (232,'Blahut','Judith S.','judithb@uscb.edu','Professor','EDCI, EDEC, EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (233,'Blair','John P.','johnb@uscb.edu','Professor','COMM, ENGL, THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (234,'Blanchard-Creason','Wendy L.','wendyb@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (235,'Bliemeister','Marie A.','marieb@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (236,'Bloom','Brad L.','bradb@uscb.edu','Professor','RELG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (237,'Bolden','Stephania','stephaniab@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (238,'Bond','Christopher','christopherb@uscb.edu','Professor','BADM, MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (239,'Bond','Christopher J.','christopherb@uscb.edu','Professor','MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (240,'Boniecki','Kelli','kellib@uscb.edu','Professor','EDCI, EDEL, EDPY, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (241,'Borders','Andrew J.','andrewb@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (242,'Borgianini','Stephen A.','stephenb@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (243,'Borton','Brett A.','brettb@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (244,'Bouthillet','Kelly A.','kellyb@uscb.edu','Professor','NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (245,'Bowen','John R.','johnb@uscb.edu','Professor','BADM, ENGL, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (246,'Bowers','William K.','williamb@uscb.edu','Professor','ACCT, BADM, HRTM, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (247,'Boyle','William P.','williamb@uscb.edu','Professor','HONS, PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (248,'Brabham','Heather K.','heatherb@uscb.edu','Professor','EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (249,'Brame','Benjamin','benjaminb@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (250,'Brandt','Kenneth C.','kennethb@uscb.edu','Professor','ASTR',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (251,'Bredwell','Deanna R.','deannab@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (252,'Brewer','Stacie M.','stacieb@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (253,'Brock','Ellen M.','ellenb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (254,'Brockington','Djuanna M.','djuannab@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (255,'Brooks','Gary T.','garyb@uscb.edu','Professor','STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (256,'Brown','Carmen E.','carmenb@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (257,'Brown','Christine','christineb@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (258,'Brown','Emilee','emileeb@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (259,'Bruder','Candace L.','candaceb@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (260,'Brugler','Mercer R.','mercerb@uscb.edu','Professor','BIOL, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (261,'Bryan','Jessica W.','jessicab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (262,'Buco','William M.','williamb@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (263,'Buldo','Deborah A.','deborahb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (264,'Burcin','Laura B.','laurab@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (265,'Burckhalter','Teresa S.','teresab@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (266,'Burks-Hale','Nikita M.','nikitab@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (267,'Burns','Eric V.','ericb@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (268,'Burns','Rachel L.','rachelb@uscb.edu','Professor','EDCI, EDEC, EDEL, EDME, EDPH, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (269,'Bushey','Dean E.','deanb@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (270,'Butcher','Tyler','tylerb@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (271,'Butler','Chesanny','chesannyb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (272,'Butler','Clinton J.','clintonb@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (273,'Byerly','Robin T.','robinb@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (274,'Byrd','Elizabeth A.','elizabethb@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (275,'Caldwell','Jill E.','jillc@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (276,'Calvert','Charles L.','charlesc@uscb.edu','Professor','HRTM, INTL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (277,'Cameron','Richard D.','richardc@uscb.edu','Professor','MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (278,'Campbell','John A.','johnc@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (279,'Canada','Brian A.','bcanada@uscb.edu','Professor','CSCI, CSXE, HONS, IDST, ISAT, MART',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (280,'Cannon','John B.','johnc@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (281,'Capello','Rebecca K.','rebeccac@uscb.edu','Professor','BIOL, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (282,'Capozzoli','Lynn','lynnc@uscb.edu','Professor','EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (283,'Carberry','Patrick J.','patrickc@uscb.edu','Professor','BADM, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (284,'Carey','Brian E.','brianc@uscb.edu','Professor','HONS, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (285,'Carlson-Myer','Crystal R.','crystalc@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (286,'Carrington','Matthew R.','matthewc@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (287,'Carroll','Teresa M.','teresac@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (288,'Catma','Serkan','serkanc@uscb.edu','Professor','BADM, ECON',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (289,'Cavanagh','Kimberly K.','kimberlyc@uscb.edu','Professor','AFAM, ANTH, HIST, HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (290,'Cave','Carlos V.','carlosc@uscb.edu','Professor','SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (291,'Caymaz','Kenan','kenanc@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (292,'Chambers','Alison K.','alisonc@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (293,'Cheatham','Tracy','tracyc@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (294,'Cherry','David L.','davidc@uscb.edu','Professor','BADM, ECON, HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (295,'Chester','Kelley G.','kelleyc@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (296,'Chiacchiero','John','johnc@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (297,'Chojnowski','Jena L.','jenac@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (298,'Cieplowski','Tyler','tylerc@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (299,'Cifaldi','Barbara H.','barbarac@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (300,'Ciresi','Lisa V.','lisac@uscb.edu','Professor','ARTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (301,'Cobb','Warren','warrenc@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (302,'Coccia','Joseph S.','josephc@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (303,'Cohan','Deborah J.','deborahc@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (304,'Collins','Leslie R.','lesliec@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (305,'Comitz','Paul H.','paulc@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (306,'Cone','April R.','aprilc@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (307,'Cook','Paul G.','paulc@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (308,'Cooke-Jackson','Angela','angelac@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (309,'Cooley','Kelly','kellyc@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (310,'Cooper Ward','Dafina M.','dafinac@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (311,'Cosley','Brandon','brandonc@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (312,'Costa','Allan J.','allanc@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (313,'Councell','Laura D.','laurac@uscb.edu','Professor','MUSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (314,'Crews','Melody P.','melodyc@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (315,'Crews','Virginia G.','virginiac@uscb.edu','Professor','ACCT, BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (316,'Critchlow','Cassandra L.','cassandrac@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (317,'Cudahy','Brian J.','brianc@uscb.edu','Professor','PHIL, RELG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (318,'Culbertson','Brittany S.','brittanyc@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (319,'Cunningham','Joseph P.','josephc@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (320,'D''Antonio','Edward L.','edwardd@uscb.edu','Professor','BIOL, CHEM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (321,'D''Antonio','Jennifer','jenniferd@uscb.edu','Professor','BIOL, CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (322,'Dakolios','Tara M.','tarad@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (323,'Darden','Mary','maryd@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (324,'Daugherty','Crystal','crystald@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (325,'Davis','Alicia','aliciad@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (326,'Davis','Sarah','sarahd@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (327,'Davis-Wright','Joan M.','joand@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (328,'Dawson','Audrey R.','audreyd@uscb.edu','Professor','ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (329,'Deaton','William','williamd@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (330,'Debroy','Swati','swatid@uscb.edu','Professor','CSCI, MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (331,'Deinema','Mason S.','masond@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (332,'Delaney','Lindsay M.','lindsayd@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (333,'Deming','Emily H.','emilyd@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (334,'Demir','Firuz','firuzd@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (335,'Deneeve','Ian K.','iand@uscb.edu','Professor','ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (336,'Dennis','Bryan','bryand@uscb.edu','Professor','BADM, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (337,'Dennison','Doriann H.','doriannd@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (338,'Devries','Blair E.','blaird@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (339,'Dickman','Matthew J.','matthewd@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (340,'Dirisipamu','Flowrence Nikitha','flowrenced@uscb.edu','Professor','CSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (341,'Dopf','Kevin C.','kevind@uscb.edu','Professor','HONS, POLI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (342,'Dotherow','James E.','jamesd@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (343,'Downey','David A.','davidd@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (344,'Draud','Travis E.','travisd@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (345,'Drawdy','Terry N.','terryd@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (346,'Dubose','Michael','michaeld@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (347,'Dudas','Kimberly','kimberlyd@uscb.edu','Professor','ENTR, HPRO, HRTM, NURS, PEDU, PUBH, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (348,'Duffy','James A.','jamesd@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (349,'Dugger','Barbara R.','barbarad@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (350,'Dunn','Stanley K.','stanleyd@uscb.edu','Professor','CHEM, PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (351,'Durham','Dana','danad@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (352,'Edmunds','Morgan P.','morgane@uscb.edu','Professor','HONS, NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (353,'Edwards','Jennifer','jennifere@uscb.edu','Professor','ACCT, BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (354,'Elyaderani','Hadis','hadise@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (355,'Ember','Leon M.','leone@uscb.edu','Professor','MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (356,'Emswiler','Jennifer','jennifere@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (357,'Erdei','Ronald','erdei@uscb.edu','Professor','CSCI, ISAT','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (358,'Estell','Christine M.','christinee@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (359,'Eubanks','William L.','williame@uscb.edu','Professor','CHEM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (360,'Evans','Zachary C.','zacharye@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (361,'Ezedi','Shannel','shannele@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (362,'Faciszewski','Nanette J.','nanettef@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (363,'Fairchild','Jennifer L.','jenniferf@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (364,'Fakunding','John','johnf@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (365,'Falgiani','Angelo A.','angelof@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (366,'Falkner','Ted J.','tedf@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (367,'Fall','Patricia A.','patriciaf@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (368,'Farrell','Carmen B.','carmenf@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (369,'Farris','Amiri','amirif@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (370,'Fazio','Gia','giaf@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (371,'Fenderson','Inelisa M.','inelisaf@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (372,'Ferguson','Ashley N.','ashleyf@uscb.edu','Professor','MATH, PHYS, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (373,'Ferguson','Christine J.','christinef@uscb.edu','Professor','EDEC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (374,'Ferguson','Linda A.','lindaf@uscb.edu','Professor','EDEC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (375,'Ferrick','Cathleen P.','cathleenf@uscb.edu','Professor','HMSV, HONS, PSYC, SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (376,'Fitzgerald','Carey J.','careyf@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (377,'Fletcher','Wesla L.','weslaf@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (378,'Florencio','Melanie J.','melanief@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (379,'Flowers','Cynthia','cynthiaf@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (380,'Flowers','Mary E.','maryf@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (381,'Folsom','W. D.','wf@uscb.edu','Professor','ECON',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (382,'Foss','Michael E.','michaelf@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (383,'Freeman','Dawn H.','dawnf@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (384,'Fryer','Thomas B.','thomasf@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (385,'Fusi','Davide','davidef@uscb.edu','Professor','HONS, IDST, MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (386,'Gaither','Bernard T.','bernardg@uscb.edu','Professor','EDPH, PEDU, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (387,'Galbreath','Alayne F.','alayneg@uscb.edu','Professor','EDCI, EDEC, EDEL, EDPH, EDPY, EDRD, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (388,'Galloway','Kimberly A.','kimberlyg@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (389,'Garbarino','Charles L.','charlesg@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (390,'Gardner','Vicki L.','vickig@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (391,'Garinger','Andrew K.','andrewg@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (392,'Gavant','Ashlie C.','ashlieg@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (393,'Geier','Andrew B.','andrewg@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (394,'Gellar','Lauren','laureng@uscb.edu','Professor','HPRO',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (395,'Gentzler','Robert','robertg@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (396,'George','Hilary','hilaryg@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (397,'Gibson','Ian B.','iang@uscb.edu','Professor','BIOL, CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (398,'Gibson','Suzanne L.','suzanneg@uscb.edu','Professor','HONS, HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (399,'Gill','Diana','dianag@uscb.edu','Professor','HMSV, HPRO, PEDU, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (400,'Givens-Franklin','Shantanique K.','shantaniqueg@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (401,'Glassman','Tavis J.','tavisg@uscb.edu','Professor','HPRO, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (402,'Glasson','James P.','jamesg@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (403,'Glasson','Mary C.','maryg@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (404,'Glaze','Brian N.','briang@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (405,'Godek','Jessica L.','jessicag@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (406,'Godowns','Katie L.','katieg@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (407,'Golabek','Sue C.','sueg@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (408,'Goodwin','Sheilia R.','sheiliag@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (409,'Gordon','Brittany  .','brittanyg@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (410,'Gordon','Michelle S.','michelleg@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (411,'Griesse','James M.','jamesg@uscb.edu','Professor','HONS, SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (412,'Griffin','Connie A.','connieg@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (413,'Grile','Courtney H.','courtneyg@uscb.edu','Professor','THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (414,'Grubbs','Cortney S.','cortneyg@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (415,'Guicherit','Christa J.','christag@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (416,'Guittar','Nicholas A.','nicholasg@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (417,'Gummow','Andrew J.','andrewg@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (418,'Gupta','Atul M.','atulg@uscb.edu','Professor','BIOL, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (419,'Gusmaroli','Giuliana','giulianag@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (420,'Haering','Samantha J.','samanthah@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (421,'Haist','Gordon','gordonh@uscb.edu','Professor','LBST, PHIL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (422,'Halbert','Lee-Ann','leeannh@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (423,'Hall','Kristen N.','kristenh@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (424,'Hall','Susan W.','susanh@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (425,'Hall','Tressa','tressah@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (426,'Hallisy','Beth H.','bethh@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (427,'Hamilton','Chad O.','chadh@uscb.edu','Professor','PSYC, RELG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (428,'Hamilton','Tiffany-Dawn A.','tiffanydawnh@uscb.edu','Professor','BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (429,'Hamm','Ashley L.','ashleyh@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (430,'Hammond','Elizabeth  .','elizabethh@uscb.edu','Professor','EDCI, EDEC, EDEX, EDPY, EDRD, EDRM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (431,'Hampson','Courtney','courtneyh@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (432,'Hampson','Courtney E.','courtneyh@uscb.edu','Professor','COMM, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (433,'Hanscom','Ryan J.','ryanh@uscb.edu','Professor','BIOL, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (434,'Hardin','Jon-Michael','jonmichaelh@uscb.edu','Professor','BIOL, HONS, PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (435,'Harris','Colleen','colleenh@uscb.edu','Professor','THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (436,'Harris','Jay','jayh@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (437,'Harris','Robert W.','roberth@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (438,'Harrison','Christopher','christopherh@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (439,'Hart','Barbara L.','barbarah@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (440,'Hartley','Kyra L.','kyrah@uscb.edu','Professor','EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (441,'Haskell','Heather G.','heatherh@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (442,'Heath','Wayne','wayneh@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (443,'Heberling','Edward L.','edwardh@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (444,'Heiens','Richard A.','richardh@uscb.edu','Professor','BADM, HONS, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (445,'Heightland','Matthew','matthewh@uscb.edu','Professor','ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (446,'Hennigan','James M.','jamesh@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (447,'Henshaw','William','williamh@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (448,'Henz','Thomas','thomash@uscb.edu','Professor','BADM, ENTR, HRTM, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (449,'Hernandez','Susana','susanah@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (450,'Higgins','Luke B.','lukeh@uscb.edu','Professor','ANTH, IDST, RELG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (451,'Hoel','Pamela C.','pamelah@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (452,'Hoffer','Lauren N.','laurenh@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (453,'Hogenboom','Timothy J.','timothyh@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (454,'Holderfield','Karen A.','karenh@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (455,'Holland','Alice R.','aliceh@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (456,'Hollinger','Pamela','pamelah@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (457,'Hollis','Gregory P.','gregoryh@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (458,'Hollis','Meldon','meldonh@uscb.edu','Professor','AFAM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (459,'Holmes','Gloria G.','gloriah@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (460,'Holmes','Stacey','staceyh@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (461,'Holt','Jan R.','janh@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (462,'Hooten','Jackson','jacksonh@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (463,'Hoover','Rachel E.','rachelh@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (464,'Horne Hirshout','Sasha S.','sashah@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (465,'Horne','Sasha S.','sashah@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (466,'Horner','Richard J.','richardh@uscb.edu','Professor','POLI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (467,'Howell','David R.','davidh@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (468,'Hoy','Kathryn I.','kathrynh@uscb.edu','Professor','HONS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (469,'Hritz','Nancy M.','nancyh@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (470,'Huemme','Robert C.','roberth@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (471,'Huggins','Amy','amyh@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (472,'Hull','Sarah D.','sarahh@uscb.edu','Professor','HMSV, PSYC, PUBH, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (473,'Humes','Courtney D.','courtneyh@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (474,'Hunnicutt','Melodie A.','melodieh@uscb.edu','Professor','HMSV, HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (475,'Husch','Jerri A.','jerrih@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (476,'Hutchison','Lynne M.','lynneh@uscb.edu','Professor','GLST, HONS, NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (477,'Ibrahim','Satin','satini@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (478,'Iglesias','Jose Luis C.','josei@uscb.edu','Professor','BADM, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (479,'Iliff','Joel R.','joeli@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (480,'Indelicato','Andrew','andrewi@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (481,'Ingram','Carole T.','carolei@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (482,'Iwasa','Akira','akirai@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (483,'Jacobs','Melissa','melissaj@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (484,'James','Timothy M.','timothyj@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (485,'Jarmulowicz','Mary A.','maryj@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (486,'Ji','Yiming','yimingj@uscb.edu','Professor','CSCI, CSXE',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (487,'Jimenez','Chelsea','chelseaj@uscb.edu','Professor','IDST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (488,'Johns','Michael P.','michaelj@uscb.edu','Professor','MUSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (489,'Johnson','Deleon','deleonj@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (490,'Johnson','Elizabeth L.','elizabethj@uscb.edu','Professor','EDCI, EDEC, EDEL, EDME, EDPH, EDRD, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (491,'Johnson','Emily S.','emilyj@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (492,'Johnson','Joleesa A.','joleesaj@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (493,'Jones Williams','Morgin','morginj@uscb.edu','Professor','HONS, MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (494,'Jones','Amalia C.','amaliaj@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (495,'Jones','Jeffrey','jeffreyj@uscb.edu','Professor','BIOL, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (496,'Jones','Kathryn E.','kathrynj@uscb.edu','Professor','MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (497,'Jones','Sidney V.','sidneyj@uscb.edu','Professor','CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (498,'Kamradt','Florence T.','florencek@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (499,'Kearney','Jennifer E.','jenniferk@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (500,'Kearney-Nunnery','Rose','rosek@uscb.edu','Professor','HPRO, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (501,'Keats','Kim L.','kimk@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (502,'Keith','Charles H.','charlesk@uscb.edu','Professor','BIOL, CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (503,'Keller','Timothy W.','timothyk@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (504,'Kennelly','Samantha N.','samanthak@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (505,'Kiernan','Katrina','katrinak@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (506,'Kilgore','Robert E.','robertk@uscb.edu','Professor','ENGL, IDST, THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (507,'King','Kimberly','kimberlyk@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (508,'King','Matthew L.','matthewk@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (509,'Kingsbury','Sean','seank@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (510,'Kinyon','Kathryn','kathrynk@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (511,'Kirkpatrick','Laura A.','laurak@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (512,'Knapp','Sandra K.','sandrak@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (513,'Knop','Brian','briank@uscb.edu','Professor','HONS, SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (514,'Knorr','Jodi L.','jodik@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (515,'Kramer','Maria','mariak@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (516,'Kratky','Rena L.','renak@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (517,'Krebs','Salome L.','salomek@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (518,'Kristoff','Emily Y.','emilyk@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (519,'Kuehn','Joanne','joannek@uscb.edu','Professor','HONS, HPRO, NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (520,'Kunkle','Amy C.','amyk@uscb.edu','Professor','EDEC, EDEL, EDRD, ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (521,'Lahar','Cindy J.','cindyl@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (522,'Lambert','Daniel B.','daniell@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (523,'Lambert','Jane L.','janel@uscb.edu','Professor','ACCT, BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (524,'Lamkin','Randolph','randolphl@uscb.edu','Professor','COMM, SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (525,'Lancaster','Holli L.','hollil@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (526,'Lancaster','Reilly','reillyl@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (527,'Landrum','Robert H.','robertl@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (528,'Lang','Lauren K.','laurenl@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (529,'Lawrence','Jayln A.','jaylnl@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (530,'Layton','Shawn','shawnl@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (531,'Leadem','John J.','johnl@uscb.edu','Professor','HMSV, HONS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (532,'Leaphart','Amy E.','amyl@uscb.edu','Professor','ENGL, HONS, IDST, LBST, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (533,'Leblanc','Jeffrey D.','jeffreyl@uscb.edu','Professor','BADM, HONS, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (534,'Lee','Amber','amberl@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (535,'Lee','Linnea','linneal@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (536,'Lefavi','Robert G.','robertl@uscb.edu','Professor','HONS, HPRO, HRTM, PEDU, PSYC, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (537,'Lejeune','Danelle','danellel@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (538,'Lepage','Heather','heatherl@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (539,'Lewis','Thomas E.','thomasl@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (540,'Liang','Xuwei','xliang@uscb.edu','Professor','CSCI, HONS, ISAT, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (541,'Lienert','Laura A.','laural@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (542,'Liff','Carol A.','caroll@uscb.edu','Professor','EDEC, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (543,'Light','Theodora H.','theodoral@uscb.edu','Professor','ANTH, HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (544,'Lilley','Wayne R.','waynel@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (545,'Lockhart','Joshua C.','joshual@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (546,'Locklin','Amy','amyl@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (547,'Logan','Deborah L.','deborahl@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (548,'Logue','Lindsey N.','lindseyl@uscb.edu','Professor','PEDU, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (549,'Long','Barry O.','barryl@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (550,'Long','Jill A.','jilll@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (551,'Lott','Robert A.','robertl@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (552,'Lott','Sherry','sherryl@uscb.edu','Professor','EDEC, EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (553,'Lotz','Diana L.','dianal@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (554,'Love','Christopher B.','christopherl@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (555,'Lovecchio','Michael','michaell@uscb.edu','Professor','EDPH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (556,'Lovell','Laurie L.','lauriel@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (557,'Lowther','Jessica M.','jessical@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (558,'Lucas','Sarah N.','sarahl@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (559,'Lundin','John H.','johnl@uscb.edu','Professor','MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (560,'Macavoy-Sorochen','Kim M.','kimm@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (561,'Macdonell','Gregory M.','gregorym@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (562,'Macfarland','Julia E.','juliam@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (563,'Mack','Ahron J.','ahronm@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (564,'Madden','Kathryn R.','kathrynm@uscb.edu','Professor','BIOL, EDCI, EDEC, EDEL, EDME, EDRD, ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (565,'Madrid','Paige N.','paigem@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (566,'Malphrus','P. Ellen','pm@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (567,'Mann','Renee','reneem@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (568,'Manor','Jalen M.','jalenm@uscb.edu','Professor','HONS, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (569,'Maraffi','Christopher','christopherm@uscb.edu','Professor','ARTH, ARTS, MART',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (570,'Marlowe','Bruce A.','brucem@uscb.edu','Professor','EDCI, EDEC, EDEL, EDEX, EDFO, EDME, EDPY, HMSV, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (571,'Marshall','Iii','iiim@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (572,'Martin','Vicki A.','vickim@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (573,'Marzec','Agata','agatam@uscb.edu','Professor','ENGL, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (574,'Mathe','Alison M.','alisonm@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (575,'Mau','Kari','karim@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (576,'Maxwell','Mary K.','marym@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (577,'McAdams','William W.','williamm@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (578,'McAden','Jill M.','jillm@uscb.edu','Professor','EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (579,'McCallister','Stephanie','stephaniem@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (580,'McClure','Ellen C.','ellenm@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (581,'McCombs','Kelly L.','kellym@uscb.edu','Professor','HONS, HRTM, IDST, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (582,'McCoy','Erin','erinm@uscb.edu','Professor','CSCI, ENGL, HONS, IDST, LBST, PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (583,'McCulloch','Gary S.','garym@uscb.edu','Professor','EDFO',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (584,'McDuffie','Amanda','amandam@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (585,'McGee','Lynn W.','lynnm@uscb.edu','Professor','BADM, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (586,'McIlveene','Martha L.','martham@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (587,'McNulty','Melissa M.','melissam@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (588,'McQuillen','Jeffrey P.','jeffreym@uscb.edu','Professor','ENGL, HONS, THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (589,'Melvin','Mark A.','markm@uscb.edu','Professor','BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (590,'Meriwether','Anna T.','annam@uscb.edu','Professor','BIOL, CHEM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (591,'Merwin','Deborah P.','deborahm@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (592,'Messick','Kyle J.','kylem@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (593,'Michael','Dustin','dustinm@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (594,'Michatek','Robert J.','robertm@uscb.edu','Professor','CSCI, MGMT, MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (595,'Miegel','Mitchell P.','mitchellm@uscb.edu','Professor','SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (596,'Miller','Patricia A.','patriciam@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (597,'Mills','John A.','johnm@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (598,'Mincey','Rhonda','rhondam@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (599,'Mitra','Aditi','aditim@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (600,'Monahan','Quin T.','quinm@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (601,'Montie','Eric W.','ericm@uscb.edu','Professor','BIOL, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (602,'Moore','Kasie','kasiem@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (603,'Moore','Peter D.','peterm@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (604,'Moreno','Cyrenna L.','cyrennam@uscb.edu','Professor','ACCT, BADM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (605,'Morgan','Daniel','danielm@uscb.edu','Professor','GEOG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (606,'Morman','Carly F.','carlym@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (607,'Morris','Joseph B.','josephm@uscb.edu','Professor','HIST, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (608,'Morris','Olivia S.','oliviam@uscb.edu','Professor','EDCI, EDME, EDRD, ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (609,'Moss','Rachel K.','rachelm@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (610,'Munaco','Lori A.','lorim@uscb.edu','Professor','EDEC, EDEL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (611,'Mundey','Peter J.','peterm@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (612,'Myers','Gwen D.','gwenm@uscb.edu','Professor','EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (613,'Nadeau','Angela L.','angelan@uscb.edu','Professor','HMSV, HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (614,'Nagid','Stefanie M.','stefanien@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (615,'Nash','Barbara A.','barbaran@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (616,'Neff','Victoria N.','victorian@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (617,'Nelson','Benjamin J.','benjaminn@uscb.edu','Professor','HIST, SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (618,'Newton','Megan N.','megann@uscb.edu','Professor','HMSV, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (619,'Nishioka','Frances E.','francesn@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (620,'Nixon','Leah N.','leahn@uscb.edu','Professor','ENGL, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (621,'Norton','Sarah E.','sarahn@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (622,'O''Connor','Teagan A.','teagano@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (623,'O''Sullivan','Rebecca C.','rebeccao@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (624,'Oakley','William F.','williamo@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (625,'Oconnor','Stephen J.','stepheno@uscb.edu','Professor','ACCT, HONS, HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (626,'Olivetti','Keri','kerio@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (627,'Olsson','Karen E.','kareno@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (628,'Ornes','Lynne L.','lynneo@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (629,'Osbaldiston','Richard J.','richardo@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (630,'Osment','Emma G.','emmao@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (631,'Overton','Barbara C.','barbarao@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (632,'Owen','Sarah','saraho@uscb.edu','Professor','EDCI, EDEC, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (633,'Palmer','Kirsten P.','kirstenp@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (634,'Parker','Thomas C.','thomasp@uscb.edu','Professor','ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (635,'Parks','Jon P.','jonp@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (636,'Pate','George J.','georgep@uscb.edu','Professor','ENGL, IDST, THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (637,'Pawelek','Kasia A.','kasiap@uscb.edu','Professor','MATH, STAT', NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (638,'Pawelek','Lukasz D.','lukaszp@uscb.edu','Professor','GERM, HONS, SPAN','Good Standing');
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (639,'Pedersen','Andrew S.','andrewp@uscb.edu','Professor','BADM, ENTR, HONS, MGMT, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (640,'Peek','Mary R.','maryp@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (641,'Peery','Angela','angelap@uscb.edu','Professor','COMM, EDCI, EDRD, ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (642,'Pelletier','James','jamesp@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (643,'Penner','Chad R.','chadp@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (644,'Perkins','Karey','kareyp@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (645,'Perry','Harry C.','harryp@uscb.edu','Professor','EDCI, PEDU, SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (646,'Peterson','Jason A.','jasonp@uscb.edu','Professor','COMM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (647,'Petrucci','Joan M.','joanp@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (648,'Pettay','Daniel T.','danielp@uscb.edu','Professor','BIOL, HONS, MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (649,'Phillips','Pamela A.','pamelap@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (650,'Phillips','Stacee N.','staceep@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (651,'Phoungphol','Piyaphol','piyapholp@uscb.edu','Professor','CSCI, CSXE, ENGR',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (652,'Ponce','Chelsea M.','chelseap@uscb.edu','Professor','IDST, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (653,'Ponder','Anna K.','annap@uscb.edu','Professor','POLI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (654,'Poore','Daphne M.','daphnep@uscb.edu','Professor','EDCI, EDEC, EDEL, EDFO, EDPH, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (655,'Powell','Alyssa B.','alyssap@uscb.edu','Professor','HONS, HPRO, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (656,'Pratt','Virginia G.','virginiap@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (657,'Prestby','Kelly','kellyp@uscb.edu','Professor','ACCT, BADM, MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (658,'Prokopovich','Jenna','jennap@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (659,'Ptacin','Anna C.','annap@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (660,'Quickmire','Timothy J.','timothyq@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (661,'Raley','Jessica A.','jessicar@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (662,'Randazzo','Rebecca A.','rebeccar@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (663,'Reading','Nancy L.','nancyr@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (664,'Reed','Richard P.','richardr@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (665,'Reese','Natalee D.','nataleer@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (666,'Reibel','Melody D.','melodyr@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (667,'Reynolds','Alison A.','alisonr@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (668,'Ricardo','Elizabeth','elizabethr@uscb.edu','Professor','ENGL, HONS, IDST, THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (669,'Ritchie','Kimberly B.','kimberlyr@uscb.edu','Professor','BIOL, GLST, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (670,'Rizzi','Mary C.','maryr@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (671,'Rizzi','Maryanne V.','maryanner@uscb.edu','Professor','EDCI, EDEC, EDEL, EDME',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (672,'Roberts','Summer C.','summerr@uscb.edu','Professor','HMSV, HONS, PSYC, SOCY, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (673,'Robertson','Alyssa','alyssar@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (674,'Robinson','Christopher A.','christopherr@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (675,'Robinson','Christopher T.','christopherr@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (676,'Robinson','Dawn M.','dawnr@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (677,'Robinson','Leigha M.','leighar@uscb.edu','Professor','HONS, PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (678,'Rochon','Thomas R.','thomasr@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (679,'Rodriquez','Cristina','cristinar@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (680,'Rogers','Stephen E.','stephenr@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (681,'Ronaszegi','Ida T.','idar@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (682,'Roos','Susan J.','susanr@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (683,'Rose','Tameka N.','tamekar@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (684,'Roseneau','Mary H.','maryr@uscb.edu','Professor','EDCI, EDEC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (685,'Rosenthal','Shannan','shannanr@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (686,'Ross','John B.','johnr@uscb.edu','Professor','MGSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (687,'Rosswurm','Jacqueline M.','jacqueliner@uscb.edu','Professor','EDEC, EDEL, EDRD',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (688,'Rotella','Lauren M.','laurenr@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (689,'Rough','Theresa N.','theresar@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (690,'Runyan','Catherine F.','catheriner@uscb.edu','Professor','ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (691,'Russell','Nadine','nadiner@uscb.edu','Professor','ACCT, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (692,'Ryan','Pia','piar@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (693,'Rychalsky','Laura F.','laurar@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (694,'Safdi','Tabitha L.','tabithas@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (695,'Salazar','John P.','johns@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (696,'Sams','Laurel A.','laurels@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (697,'Sanchez','Alexander R.','alexanders@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (698,'Sanders','Manuel J.','manuels@uscb.edu','Professor','MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (699,'Satterfield-Price','Julie','julies@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (700,'Savidge','Laurie A.','lauries@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (701,'Sawyer','Caroline','carolines@uscb.edu','Professor','COMM, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (702,'Sayre','Julia B.','julias@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (703,'Schneider','Danielle','danielles@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (704,'Schutz','Stephen R.','stephens@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (705,'Scott','Erin B.','erins@uscb.edu','Professor','BIOL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (706,'Seabrook','Michelene R.','michelenes@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (707,'Seim','Sarah E.','sarahs@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (708,'Senn','Mark D.','marks@uscb.edu','Professor','HPRO',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (709,'Serieux','Elizabeth','elizabeths@uscb.edu','Professor','BADM, HPRO, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (710,'Sevim','Volkan','volkans@uscb.edu','Professor','EDCI, EDME, MATH, STAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (711,'Shaffer','Judith M.','judiths@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (712,'Shao','Lawrence','lawrences@uscb.edu','Professor','BADM, HONS, MGMT, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (713,'Shay','Heather','heathers@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (714,'Shelley','Justin','justins@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (715,'Sherrer','Melissa S.','melissas@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (716,'Shinn','Earl W.','earls@uscb.edu','Professor','BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (717,'Shinn','James M.','jamess@uscb.edu','Professor','HIST, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (718,'Shirley','Amber M.','ambers@uscb.edu','Professor','BIOL, CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (719,'Shookman','Cheryl R.','cheryls@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (720,'Shroyer','Ashley R.','ashleys@uscb.edu','Professor','HONS, NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (721,'Sidletsky','James','jamess@uscb.edu','Professor','ARTS, CSCI, HONS, MART',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (722,'Simmons','Angela D.','angelas@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (723,'Simmons','David S.','davids@uscb.edu','Professor','ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (724,'Simmons','Kimberly E.','kimberlys@uscb.edu','Professor','AFAM, ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (725,'Simon','Paul G.','pauls@uscb.edu','Professor','PEDU, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (726,'Singleton-Murray','Juanita','juanitas@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (727,'Skees','Murray W.','murrays@uscb.edu','Professor','IDST, PHIL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (728,'Skipper','George E.','georges@uscb.edu','Professor','SPAN',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (729,'Slachta','Patricia A.','patricias@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (730,'Slesinger','Warren A.','warrens@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (731,'Slye','Sarah E.','sarahs@uscb.edu','Professor','HIST, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (732,'Smalls','Niasia','niasias@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (733,'Smigelski','Anna M.','annas@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (734,'Smith','Bradley A.','bradleys@uscb.edu','Professor','PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (735,'Smith','Emily L.','emilys@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (736,'Smith','Eva M.','evas@uscb.edu','Professor','HRTM, SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (737,'Smith','George','georges@uscb.edu','Professor','ACCT, BADM, HONS, MGMT, MGSC, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (738,'Smith','Joanne L.','joannes@uscb.edu','Professor','EDPH, PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (739,'Smith','Morgan A.','morgans@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (740,'Smith','Nicholas H.','nicholass@uscb.edu','Professor','EDPY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (741,'Snoddy','Catherine','catherines@uscb.edu','Professor','COMM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (742,'Sobel','Matthew','matthews@uscb.edu','Professor','HPRO',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (743,'Spearen','Charlene','charlenes@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (744,'Spetrino','William A.','williams@uscb.edu','Professor','BADM, ECON',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (745,'Spirrison','Charles L.','charless@uscb.edu','Professor','HMSV, PSYC, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (746,'Sproul','Gordon D.','gordons@uscb.edu','Professor','BIOL, CHEM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (747,'Staples','Lionel B.','lionels@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (748,'Staton','Joseph L.','josephs@uscb.edu','Professor','BIOL, HONS, MSCI, PHYS, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (749,'Stolfe','Christian L.','christians@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (750,'Strohecker','Daniel','daniels@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (751,'Stuart','Aurel E.','aurels@uscb.edu','Professor','MGMT, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (752,'Sturges','Kathy W.','kathys@uscb.edu','Professor','EDCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (753,'Sturgis','Cynthia L.','cynthias@uscb.edu','Professor','EDEC, EDEL, EDRD, ENGL, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (754,'Sullivan','Amy M.','amys@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (755,'Summa','Caroline A.','carolines@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (756,'Sutton','Gary A.','garys@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (757,'Swamy Asari','Sreekumar','sreekumars@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (758,'Sweeney','Agnes','agness@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (759,'Swehla','Tessa S.','tessas@uscb.edu','Professor','ENGL, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (760,'Swift','Peter E.','peters@uscb.edu','Professor','BADM, HONS, MGMT, MKTG',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (761,'Swofford','Sarah C.','sarahs@uscb.edu','Professor','EDCI, ENGL, LBST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (762,'Tarr','Carol A.','carolt@uscb.edu','Professor','ENGL',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (763,'Taylor','Jamella R.','jamellat@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (764,'Taylor','Paul A.','pault@uscb.edu','Professor','HONS, MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (765,'Teixeira','Ana C.','anat@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (766,'Thomas','Najmah','najmaht@uscb.edu','Professor','AFAM, HMSV, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (767,'Thompson','Jody A.','jodyt@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (768,'Thornton','Heather L.','heathert@uscb.edu','Professor','BIOL, MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (769,'Thrasher','William J.','williamt@uscb.edu','Professor','CSCI, HONS, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (770,'Todd','Kimberly','kimberlyt@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (771,'Toler','Amanda','amandat@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (772,'Tompkins','Renarta H.','renartat@uscb.edu','Professor','EDCI, EDEC, EDEL, EDFO, EDPY, EDRD, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (773,'Toot','Abbey D.','abbeyt@uscb.edu','Professor','THEA',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (774,'Trask','Mary C.','maryt@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (775,'Tucker','Millette L.','millettet@uscb.edu','Professor','HMSV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (776,'Turner','Michael','michaelt@uscb.edu','Professor','ARTS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (777,'Upshaw','Jane T.','janeu@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (778,'Vaillancourt','Rose','rosev@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (779,'Vane','Shannon','shannonv@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (780,'Vargo','Lori J.','loriv@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (781,'Varner','Victor M.','victorv@uscb.edu','Professor','MUSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (782,'Vermilyea','Joseph D.','josephv@uscb.edu','Professor','PEDU',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (783,'Vermilyea','Kate E.','katev@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (784,'Villena-Alvarez','Juanita I.','juanitav@uscb.edu','Professor','FREN, GLST, HONS, INTL, SPAN, UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (785,'Viola','Dominic','dominicv@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (786,'Violette','Jayne L.','jaynev@uscb.edu','Professor','BADM, COMM, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (787,'Vogel','Christoph A.','christophv@uscb.edu','Professor','PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (788,'Von Harten','Laura L.','laurav@uscb.edu','Professor','ANTH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (789,'Wallace','Debra J.','debraw@uscb.edu','Professor','ASTR, MATH, PHYS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (790,'Walsh-Russo','Cecelia C.','ceceliaw@uscb.edu','Professor','SOCY',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (791,'Ward','James B.','jamesw@uscb.edu','Professor','HRTM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (792,'Warren','David A.','davidw@uscb.edu','Professor','EDPH, HPRO, NURS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (793,'Weatherhead','Charles P.','charlesw@uscb.edu','Professor','MGMT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (794,'Weatherhead','Nora K.','noraw@uscb.edu','Professor','MSCI',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (795,'Webb','Emily M.','emilyw@uscb.edu','Professor','BIOL, GLST, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (796,'Webster','Larry J.','larryw@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (797,'Weidinger','Alois K.','aloisw@uscb.edu','Professor','ACCT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (798,'Weir','Carol A.','carolw@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (799,'Welsh','Evan L.','evanw@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (800,'Wheeler','Jana L.','janaw@uscb.edu','Professor','HPRO, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (801,'Whewell','Aubrey','aubreyw@uscb.edu','Professor','HONS, PUBH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (802,'Willard','Jeremy','jeremyw@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (803,'Williams','Ellen H.','ellenw@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (804,'Williams','Susan C.','susanw@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (805,'Wilson','Linda B.','lindaw@uscb.edu','Professor','PSYC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (806,'Wing','Amber M.','amberw@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (807,'Wise','Stephen','stephenw@uscb.edu','Professor','HIST',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (808,'Wolfe','April A.','aprilw@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (809,'Woods','Gabriel L.','gabrielw@uscb.edu','Professor','MUSC',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (810,'Wright','Brandon J.','brandonw@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (811,'Wurster','Suzanne A.','suzannew@uscb.edu','Professor','HONS, NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (812,'Yamin-Afshar','Bahman','bahmany@uscb.edu','Professor','BADM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (813,'Yang','Zhao','zhaoy@uscb.edu','Professor','CSCI, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (814,'Yeager','Deonne G.','deonney@uscb.edu','Professor','UNIV',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (815,'Yeoman','Diane M.','dianey@uscb.edu','Professor','MATH',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (816,'York','Andrew W.','andrewy@uscb.edu','Professor','ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (817,'Youmans','Meagan C.','meagany@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (818,'Youmans','Meagan R.','meagany@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (819,'Zehrung','Trisha M.','trishaz@uscb.edu','Professor','NURS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (820,'Zhang','Chenjie','chenjiez@uscb.edu','Professor','COMM',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (821,'Zhang','Xiaomei','xiaomei@uscb.edu','Professor','CSCI, HONS, ISAT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (822,'Zientek','Patricia','patriciaz@uscb.edu','Professor','BIOL, HONS',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (823,'Zinn','David F.','davidz@uscb.edu','Professor','SPRT',NULL);
INSERT INTO USCBPersons(USCBID,LastName,FirstName,Email,Classification,MajorDesc,PersonStatus) VALUES (824,'Ziobrowski','Brigitte','brigittez@uscb.edu','Professor','BADM, ECON',NULL);

SET IDENTITY_INSERT USCBPersons OFF

-------------------- Ava Robinson (1st academic probation student) ------------------
--UPDATE USCBPersons
--SET PersonStatus = 'Probation'
--WHERE USCBID = 11
---------(Then Recovery)---------
--UPDATE USCBPersons
--SET PersonStatus = 'Good Standing'
--WHERE USCBID = 11

-------------------- Chloe Parker (2nd academic probation student) ------------------
--UPDATE USCBPersons
--SET PersonStatus = 'Probation'
--WHERE USCBID = 33
---------(Then Recovery)---------
--UPDATE USCBPersons
--SET PersonStatus = 'Good Standing'
--WHERE USCBID = 33

-------------------- Madison Edwards (Change Major) ---------------------------------
--UPDATE USCBPersons
--SET MajorDesc = 'PSYC'
--WHERE USCBID = 35

-------------------- Tony Stark (Name Change) ---------------------------------------
--UPDATE USCBPersons
--SET LastName = 'Heimdallson'
	--AND FirstName = 'Axl'
	--AND Email = 'HEIMDALLSONA@email.uscb.edu'
--WHERE USCBID = 46

------------------ Populate Table: Courses
INSERT INTO Courses
(
    CourseNumber,
    CourseTitle,
    CourseDesc,
    [Course Area Restrictions],
    SubjectID,
	CreditID
)
SELECT DISTINCT
    O.Course AS CourseNumber,
    O.Title AS CourseTitle,
    C.Course_Description AS CourseDesc,
    C.[Course_Area_Restrictions] AS [Course Area Restrictions],
    S.SubjectID,
	I.CreditID
FROM [MOCK_COURSE_OFFERINGS ]AS O
INNER JOIN [MOCK_COURSE_CATALOG ] AS C
    ON O.Subject = C.Subject
    AND O.Course = C.Course_Number
INNER JOIN Subjects AS S
    ON O.Subject = S.Subject
LEFT JOIN PreReqs AS P
    ON C.[Course_Area_Restrictions] = P.[Course Area Restrictions]
INNER JOIN CourseCredits AS I
	ON C.Minimum_Credit = I.MinCredits
		AND (
			 C.Maximum_Credit = I.MaxCredits
			 OR (C.Maximum_Credit IS NULL AND I.MaxCredits IS NULL)
			);

------------------ Populate Table: CourseOfferings
SET NOCOUNT ON
INSERT INTO CourseOfferings
(	
	Section,	
	MaxEnrollment,    
	CourseLocationID,	
	CourseID,    
	AcademicTermID
)
SELECT DISTINCT    
	O.Section,    
	O.Max_Enrollment AS MaxEnrollment,    
	L.CourseLocationID, 
	C.CourseID,    
	A.AcademicTermID
FROM [MOCK_COURSE_OFFERINGS ]AS O
	INNER JOIN CourseLocations AS L
		ON O.Building = L.BuildingName
			AND O.Room = L.RoomNumber
	INNER JOIN Subjects AS S
		ON O.Subject = S.Subject
	INNER JOIN Courses AS C
		ON O.Course = C.CourseNumber
			AND C.SubjectID = S.SubjectID
	INNER JOIN AcademicTerms AS A
		ON O.Academic_Period = A.AcademicPeriod;

-------------------- Populate Table: Enrollments
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (357,11352,130,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (357,10005,135,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (638,2552,113,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (638,2600,124,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (638,19629,124,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (36,2420,124,8);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (23,39133,106,8);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (23,29934,106,5);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (23,2596,113,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (23,2217,113,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,6141,124,7);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,2365,124,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,4020,128,3);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,1325,128,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,6186,135,NULL);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (11,2380,135,5);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (33,14167,124,6);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (33,2376,124,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (33,48137,128,3);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (33,1325,128,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (74,2380,135,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (74,1325,128,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (87,2513,135,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (87,2369,135,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (87,1319,128,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (87,10136,128,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (87,12357,128,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (96,2247,135,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (96,2424,135,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (96,48140,128,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (96,12426,128,1);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (96,48960,128,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (104,3029,135,4);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (104,3223,135,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (104,5638,128,2);
INSERT INTO Enrollments(USCBID,CourseOfferingID,AcademicTermID,GradeID) VALUES (104,1013,128,1);


--SELECT
--    E.*,
--    U.LastName,
--    U.FirstName,
--    C.CourseTitle
--FROM Enrollments AS E
--INNER JOIN USCBPersons AS U
--    ON E.USCBID = U.USCBID
--INNER JOIN CourseOfferings AS CO
--    ON E.CourseOfferingID = CO.CourseOfferingID
--INNER JOIN Courses AS C
--    ON CO.CourseID = C.CourseID;

select*
from AcademicTerms