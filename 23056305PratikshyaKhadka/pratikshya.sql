SQL> START C:\database\pratikshya.sql
SQL> CREATE TABLE Program (
  2      ProgramID INT PRIMARY KEY,
  3      ProgramName VARCHAR(25) NOT NULL,
  4      Description VARCHAR(50) NOT NULL,
  5      Duration INT NOT NULL,
  6      ProgramLevel VARCHAR(25) NOT NULL,
  7      EndDate DATE NOT NULL);

Table created.

SQL> INSERT INTO Program VALUES (101, 'Computer Science', 'BSc in Computer Science', 3, 'Undergraduate', '2026-06-30');
INSERT INTO Program VALUES (101, 'Computer Science', 'BSc in Computer Science', 3, 'Undergraduate', '2026-06-30')
                                                                                                    *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> INSERT INTO Program VALUES (102, 'Business Management', 'BBA in Business Management', 3, 'Undergraduate', '2026-06-30');
INSERT INTO Program VALUES (102, 'Business Management', 'BBA in Business Management', 3, 'Undergraduate', '2026-06-30')
                                                                                                          *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> INSERT INTO Program VALUES (103, 'Mathematics', 'BSc in Mathematics', 3, 'Undergraduate', '2026-06-30');
INSERT INTO Program VALUES (103, 'Mathematics', 'BSc in Mathematics', 3, 'Undergraduate', '2026-06-30')
                                                                                          *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> INSERT INTO Program VALUES (104, 'Engineering', 'BTech in Engineering', 4, 'Undergraduate', '2027-06-30');
INSERT INTO Program VALUES (104, 'Engineering', 'BTech in Engineering', 4, 'Undergraduate', '2027-06-30')
                                                                                            *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> INSERT INTO Program VALUES (105, 'Information Technology', 'BSc in IT', 3, 'Undergraduate', '2026-06-30');
INSERT INTO Program VALUES (105, 'Information Technology', 'BSc in IT', 3, 'Undergraduate', '2026-06-30')
                                                                                            *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> INSERT INTO Program VALUES (106, 'Electrical Engineering', 'BTech in Electrical Engineering', 4, 'Undergraduate', '2027-06-30');
INSERT INTO Program VALUES (106, 'Electrical Engineering', 'BTech in Electrical Engineering', 4, 'Undergraduate', '2027-06-30')
                                                                                                                  *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> DESCRIBE Program;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PROGRAMID                                 NOT NULL NUMBER(38)
 PROGRAMNAME                               NOT NULL VARCHAR2(25)
 DESCRIPTION                               NOT NULL VARCHAR2(50)
 DURATION                                  NOT NULL NUMBER(38)
 PROGRAMLEVEL                              NOT NULL VARCHAR2(25)
 ENDDATE                                   NOT NULL DATE

SQL> CREATE TABLE Student (
  2      StudentID INT PRIMARY KEY,
  3      FirstName VARCHAR(25) NOT NULL,
  4      LastName VARCHAR(25) NOT NULL,
  5      Email VARCHAR(30) NOT NULL,
  6      EnrollmentDate DATE NOT NULL,
  7      Address VARCHAR(50) NOT NULL,
  8      ProgramID INT,
  9      CONSTRAINT fk_programid FOREIGN KEY (ProgramID) REFERENCES Program(ProgramID));

Table created.

SQL> DESCRIBE student;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 FIRSTNAME                                 NOT NULL VARCHAR2(25)
 LASTNAME                                  NOT NULL VARCHAR2(25)
 EMAIL                                     NOT NULL VARCHAR2(30)
 ENROLLMENTDATE                            NOT NULL DATE
 ADDRESS                                   NOT NULL VARCHAR2(50)
 PROGRAMID                                          NUMBER(38)

SQL> DESCRIBE Student;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 FIRSTNAME                                 NOT NULL VARCHAR2(25)
 LASTNAME                                  NOT NULL VARCHAR2(25)
 EMAIL                                     NOT NULL VARCHAR2(30)
 ENROLLMENTDATE                            NOT NULL DATE
 ADDRESS                                   NOT NULL VARCHAR2(50)
 PROGRAMID                                          NUMBER(38)

SQL> CREATE TABLE Teacher (
  2      TeacherID INT PRIMARY KEY,
  3      TeacherFirstName VARCHAR(25) NOT NULL,
  4      TeacherLastName VARCHAR(25) NOT NULL,
  5      TeacherEmail VARCHAR(30) NOT NULL,
  6      Department VARCHAR(25) NOT NULL,
  7      PhoneNumber VARCHAR(10) NOT NULL);

Table created.

SQL> DESCRIBE Teacher;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 TEACHERID                                 NOT NULL NUMBER(38)
 TEACHERFIRSTNAME                          NOT NULL VARCHAR2(25)
 TEACHERLASTNAME                           NOT NULL VARCHAR2(25)
 TEACHEREMAIL                              NOT NULL VARCHAR2(30)
 DEPARTMENT                                NOT NULL VARCHAR2(25)
 PHONENUMBER                               NOT NULL VARCHAR2(10)

SQL> CREATE TABLE Module (
  2      ModuleID INT PRIMARY KEY,
  3      ModuleName VARCHAR(25) NOT NULL,
  4      Credits INT NOT NULL,
  5      Title VARCHAR(25) NOT NULL,
  6      ProgramID INT,
  7      CONSTRAINT fk_programid1 FOREIGN KEY (ProgramID) REFERENCES Program(ProgramID));

Table created.

SQL> DESCRIBE Module;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 MODULEID                                  NOT NULL NUMBER(38)
 MODULENAME                                NOT NULL VARCHAR2(25)
 CREDITS                                   NOT NULL NUMBER(38)
 TITLE                                     NOT NULL VARCHAR2(25)
 PROGRAMID                                          NUMBER(38)

SQL> CREATE TABLE Announcement (
  2      AnnouncementID INT PRIMARY KEY,
  3      AnnouncementTitle VARCHAR(25) NOT NULL,
  4      Content VARCHAR(50) NOT NULL,
  5      AnnouncementDate DATE NOT NULL,
  6      ModuleID INT,
  7      CONSTRAINT fk_moduleid FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID));

Table created.

SQL> DESCRIBE Announcement;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ANNOUNCEMENTID                            NOT NULL NUMBER(38)
 ANNOUNCEMENTTITLE                         NOT NULL VARCHAR2(25)
 CONTENT                                   NOT NULL VARCHAR2(50)
 ANNOUNCEMENTDATE                          NOT NULL DATE
 MODULEID                                           NUMBER(38)

SQL> CREATE TABLE Assessment (
  2      AssessmentID INT PRIMARY KEY,
  3      AssessmentTitle VARCHAR(25) NOT NULL,
  4      AssessmentDeadline DATE NOT NULL,
  5      Weightage DECIMAL NOT NULL,
  6      ModuleID INT,
  7      CONSTRAINT fk_moduleid1 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID));

Table created.

SQL> DESCRIBE Assessment;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ASSESSMENTID                              NOT NULL NUMBER(38)
 ASSESSMENTTITLE                           NOT NULL VARCHAR2(25)
 ASSESSMENTDEADLINE                        NOT NULL DATE
 WEIGHTAGE                                 NOT NULL NUMBER(38)
 MODULEID                                           NUMBER(38)

SQL> CREATE TABLE Resource (
  2      ResourceID INT PRIMARY KEY,
  3      ResourceTitle VARCHAR(25) NOT NULL,
  4      ResourceType VARCHAR(25) NOT NULL,
  5      ResourceDuration INT NOT NULL,
  6      ModuleID INT,
  7      CONSTRAINT fk_moduleid2 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID));
CREATE TABLE Resource (
             *
ERROR at line 1:
ORA-00903: invalid table name 


SQL> CREATE TABLE Resource (
  2      ResourceID INT PRIMARY KEY,
  3      ResourceTitle VARCHAR(25) NOT NULL,
  4      ResourceType VARCHAR(25) NOT NULL,
  5      ResourceDuration INT NOT NULL,
  6      ModuleID INT,
  7      ModuleID INT,
  8  
SQL> 
SQL> CREATE TABLE Resources (
  2      ResourceID INT PRIMARY KEY,
  3      ResourceTitle VARCHAR(25) NOT NULL,
  4      ResourceType VARCHAR(25) NOT NULL,
  5      ResourceDuration INT NOT NULL,
  6      ModuleID INT,
  7      CONSTRAINT fk_moduleid2 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID));

Table created.

SQL> DESCRIBE Resources;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 RESOURCEID                                NOT NULL NUMBER(38)
 RESOURCETITLE                             NOT NULL VARCHAR2(25)
 RESOURCETYPE                              NOT NULL VARCHAR2(25)
 RESOURCEDURATION                          NOT NULL NUMBER(38)
 MODULEID                                           NUMBER(38)

SQL> CREATE TABLE Result (
  2      ResultID INT PRIMARY KEY,
  3      TotalMarks DECIMAL NOT NULL,
  4      Components VARCHAR(50) NOT NULL,
  5      StudentID INT,
  6      AssessmentID INT,
  7      CONSTRAINT fk_studentid FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  8      CONSTRAINT fk_assessmentid FOREIGN KEY (AssessmentID) REFERENCES Assessment(AssessmentID));

Table created.

SQL> DESCRIBE Result;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 RESULTID                                  NOT NULL NUMBER(38)
 TOTALMARKS                                NOT NULL NUMBER(38)
 COMPONENTS                                NOT NULL VARCHAR2(50)
 STUDENTID                                          NUMBER(38)
 ASSESSMENTID                                       NUMBER(38)

SQL> CREATE TABLE StudentModuleAssessment (
  2      StudentID INT,
  3      ModuleID INT,
  4      AssessmentID INT,
  5      PRIMARY KEY (StudentID, ModuleID, AssessmentID),
  6      CONSTRAINT fk_studentid1 FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  7      CONSTRAINT fk_moduleid3 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
  8      CONSTRAINT fk_assessmentid1 FOREIGN KEY (AssessmentID) REFERENCES Assessment(AssessmentID));

Table created.

SQL> DESCRIBE StudentModuleAssessment;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 MODULEID                                  NOT NULL NUMBER(38)
 ASSESSMENTID                              NOT NULL NUMBER(38)

SQL> CREATE TABLE StudentModuleResource (
  2      StudentID INT,
  3      ModuleID INT,
  4      ResourceID INT,
  5      PRIMARY KEY (StudentID, ModuleID, ResourceID),
  6      CONSTRAINT fk_studentid2 FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  7      CONSTRAINT fk_moduleid4 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
  8      CONSTRAINT fk_resourceid FOREIGN KEY (ResourceID) REFERENCES Resources(ResourceID));

Table created.

SQL> DESCRIBE StudentModuleResource;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 MODULEID                                  NOT NULL NUMBER(38)
 RESOURCEID                                NOT NULL NUMBER(38)

SQL> CREATE TABLE StudentModule (
  2      StudentID INT,
  3      ModuleID INT,
  4      ProgramID INT,
  5      PRIMARY KEY (StudentID, ModuleID),
  6      CONSTRAINT fk_studentid3 FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  7      CONSTRAINT fk_moduleid5 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
  8      CONSTRAINT fk_programid2 FOREIGN KEY (ProgramID) REFERENCES Program(ProgramID));

Table created.

SQL> DESCRIBE StudentModule;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 MODULEID                                  NOT NULL NUMBER(38)
 PROGRAMID                                          NUMBER(38)

SQL> CREATE TABLE StudentModuleTeacher (
  2      StudentID INT,
  3      ModuleID INT,
  4      TeacherID INT,
  5      PRIMARY KEY (StudentID, ModuleID, TeacherID),
  6      CONSTRAINT fk_studentid4 FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
  7      CONSTRAINT fk_moduleid6 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
  8      CONSTRAINT fk_teacherid FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID));

Table created.

SQL> DESCRIBE StudentModuleTeacher;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 STUDENTID                                 NOT NULL NUMBER(38)
 MODULEID                                  NOT NULL NUMBER(38)
 TEACHERID                                 NOT NULL NUMBER(38)

SQL> CREATE TABLE ModuleAnnouncement (
  2      AnnouncementID INT,
  3      ModuleID INT,
  4      TeacherID INT,
  5      AnnouncementDate DATE NOT NULL,
  6      AnnouncementTitle VARCHAR(25) NOT NULL,
  7      AnnouncementContent VARCHAR(50) NOT NULL,
  8      PRIMARY KEY (AnnouncementID),
  9      CONSTRAINT fk_moduleid7 FOREIGN KEY (ModuleID) REFERENCES Module(ModuleID),
 10      CONSTRAINT fk_teacherid1 FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID));

Table created.

SQL> DESCRIBE ModuleAnnouncement;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ANNOUNCEMENTID                            NOT NULL NUMBER(38)
 MODULEID                                           NUMBER(38)
 TEACHERID                                          NUMBER(38)
 ANNOUNCEMENTDATE                          NOT NULL DATE
 ANNOUNCEMENTTITLE                         NOT NULL VARCHAR2(25)
 ANNOUNCEMENTCONTENT                       NOT NULL VARCHAR2(50)

SQL> INSERT INTO Program VALUES (101, 'Computer Science', 'BSc in Computer Science', 3, 'Undergraduate', '30-June-2026');

1 row created.

SQL> INSERT INTO Program VALUES (102, 'Business Management', 'BBA in Business Management', 3, 'Undergraduate', '30-June-2026');

1 row created.

SQL> INSERT INTO Program VALUES (103, 'Mathematics', 'BSc in Mathematics', 3, 'Undergraduate', '30-June-2026');

1 row created.

SQL> INSERT INTO Program VALUES (104, 'Engineering', 'BTech in Engineering', 4, 'Undergraduate', '30-June-2027');

1 row created.

SQL> INSERT INTO Program VALUES (105, 'Information Technology', 'BSc in IT', 3, 'Undergraduate', '30-June-2026');

1 row created.

SQL> INSERT INTO Program VALUES (106, 'Electrical Engineering', 'BTech in Electrical Engineering', 4, 'Undergraduate', '30-June-2027');

1 row created.

SQL> INSERT INTO Program VALUES (107, 'Data Science', 'BSc in Data Science', 3, 'Undergraduate', '30-June-2026');

1 row created.

SQL> TRUNCATE TABLE Program;
TRUNCATE TABLE Program
               *
ERROR at line 1:
ORA-02266: unique/primary keys in table referenced by enabled foreign keys 


SQL> INSERT INTO Student VALUES (201, 'Amit', 'Shrestha', 'amit@gmail.com', '01-August-2024', 'Kathmandu, Nepal', 101),
  2  INSERT INTO Student VALUES (202, 'Sita', 'Thapa', 'sita@gmail.com', '01-August-2024', 'Pokhara, Nepal', 102),
  3  INSERT INTO Student VALUES (203, 'Hari', 'Poudel', 'hari@gmail.com', '01-August-2024', 'Lalitpur, Nepal', 103),
  4  INSERT INTO Student VALUES (204, 'Nisha', 'Gautam', 'nisha@gmail.com', '01-August-2024', 'Bhaktapur, Nepal', 104),
  5  INSERT INTO Student VALUES (205, 'Ravi', 'Bhandari', 'ravi@gmail.com', '01-August-2024', 'Chitwan, Nepal', 101),
  6  INSERT INTO Student VALUES (206, 'Maya', 'Sharma', 'maya@gmail.com', '01-August-2024', 'Biratnagar, Nepal', 102),
  7  INSERT INTO Student VALUES (207, 'Puja', 'KC', 'puja@gmail.com', '01-August-2024', 'Dhulikhel, Nepal', 103);
INSERT INTO Student VALUES (201, 'Amit', 'Shrestha', 'amit@gmail.com', '01-August-2024', 'Kathmandu, Nepal', 101),
                                                                                                                 *
ERROR at line 1:
ORA-00933: SQL command not properly ended 


SQL> INSERT INTO Student VALUES (201, 'Amit', 'Shrestha', 'amit@gmail.com', '01-August-2024', 'Kathmandu, Nepal', 101),
  2  INSERT INTO Student VALUES (202, 'Sita', 'Thapa', 'sita@gmail.com', '01-August-2024', 'Pokhara, Nepal', 102),
  3  INSERT INTO Student VALUES (203, 'Hari', 'Poudel', 'hari@gmail.com', '01-August-2024', 'Lalitpur, Nepal', 103),
  4  INSERT INTO Student VALUES (204, 'Nisha', 'Gautam', 'nisha@gmail.com', '01-August-2024', 'Bhaktapur, Nepal', 104),
  5  INSERT INTO Student VALUES (205, 'Ravi', 'Bhandari', 'ravi@gmail.com', '01-August-2024', 'Chitwan, Nepal', 101),
  6  INSERT INTO Student VALUES (206, 'Maya', 'Sharma', 'maya@gmail.com', '01-August-2024', 'Biratnagar, Nepal', 102),
  7  INSERT INTO Student VALUES (207, 'Puja', 'KC', 'puja@gmail.com', '01-August-2024', 'Dhulikhel, Nepal', 103);
INSERT INTO Student VALUES (201, 'Amit', 'Shrestha', 'amit@gmail.com', '01-August-2024', 'Kathmandu, Nepal', 101),
                                                                                                                 *
ERROR at line 1:
ORA-00933: SQL command not properly ended 


SQL> INSERT INTO Student VALUES (201, 'Amit', 'Shrestha', 'amit@gmail.com', '01-August-2024', 'Kathmandu, Nepal', 101);

1 row created.

SQL> INSERT INTO Student VALUES (202, 'Sita', 'Thapa', 'sita@gmail.com', '01-August-2024', 'Pokhara, Nepal', 102);

1 row created.

SQL> INSERT INTO Student VALUES (203, 'Hari', 'Poudel', 'hari@gmail.com', '01-August-2024', 'Lalitpur, Nepal', 103);

1 row created.

SQL> INSERT INTO Student VALUES (204, 'Nisha', 'Gautam', 'nisha@gmail.com', '01-August-2024', 'Bhaktapur, Nepal', 104);

1 row created.

SQL> INSERT INTO Student VALUES (205, 'Ravi', 'Bhandari', 'ravi@gmail.com', '01-August-2024', 'Chitwan, Nepal', 101);

1 row created.

SQL> INSERT INTO Student VALUES (206, 'Maya', 'Sharma', 'maya@gmail.com', '01-August-2024', 'Biratnagar, Nepal', 102);

1 row created.

SQL> INSERT INTO Student VALUES (207, 'Puja', 'KC', 'puja@gmail.com', '01-August-2024', 'Dhulikhel, Nepal', 103);

1 row created.

SQL> 
SQL> INSERT INTO Teacher VALUES (301, 'Ramesh', 'Nepal', 'ramesh@gmail.com', 'Computer Science', '9812345678');

1 row created.

SQL> INSERT INTO Teacher VALUES (302, 'Gita', 'Rai', 'gita@gmail.com', 'Business', '9823456789');

1 row created.

SQL> INSERT INTO Teacher VALUES (303, 'Suman', 'Shrestha', 'suman@gmail.com', 'Mathematics', '9834567890');

1 row created.

SQL> INSERT INTO Teacher VALUES (304, 'Pooja', 'Maharjan', 'pooja@gmail.com', 'Engineering', '9845678901');

1 row created.

SQL> INSERT INTO Teacher VALUES (305, 'Prakash', 'Thapa', 'prakash@gmail.com', 'Computer Science', '9856789012');

1 row created.

SQL> INSERT INTO Teacher VALUES (306, 'Madhavi', 'Joshi', 'madhavi@gmail.com', 'Business', '9867890123');

1 row created.

SQL> INSERT INTO Teacher VALUES (307, 'Binod', 'Khadka', 'binod@gmail.com', 'Mathematics', '9878901234');

1 row created.

SQL> INSERT INTO Teacher VALUES (308, 'Sita', 'Sharma', 'sita.sharma@gmail.com', 'Computer Science', '9889012345');

1 row created.

SQL> INSERT INTO Module VALUES (401, 'Programming Fundamentals', 4, 'Introduction to Programming', 101);
INSERT INTO Module VALUES (401, 'Programming Fundamentals', 4, 'Introduction to Programming', 101)
                                                               *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."MODULE"."TITLE" (actual: 
27, maximum: 25) 


SQL> INSERT INTO Module VALUES (402, 'Data Structures', 4, 'Introduction to Data Structures', 101);
INSERT INTO Module VALUES (402, 'Data Structures', 4, 'Introduction to Data Structures', 101)
                                                      *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."MODULE"."TITLE" (actual: 
31, maximum: 25) 


SQL> INSERT INTO Module VALUES (403, 'Business Management', 3, 'Basic Business Management', 102);

1 row created.

SQL> INSERT INTO Module VALUES (404, 'Discrete Mathematics', 4, 'Mathematics for Computing', 103);

1 row created.

SQL> INSERT INTO Module VALUES (405, 'Project Management', 3, 'Managing Projects Efficiently', 102);
INSERT INTO Module VALUES (405, 'Project Management', 3, 'Managing Projects Efficiently', 102)
                                                         *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."MODULE"."TITLE" (actual: 
29, maximum: 25) 


SQL> INSERT INTO Module VALUES (406, 'Database', 4, 'Fundamentals of Database Design', 104);
INSERT INTO Module VALUES (406, 'Database', 4, 'Fundamentals of Database Design', 104)
                                               *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."MODULE"."TITLE" (actual: 
31, maximum: 25) 


SQL> INSERT INTO Module VALUES (407, 'Advanced Programming', 4, 'Advanced Programming Techniques', 103);
INSERT INTO Module VALUES (407, 'Advanced Programming', 4, 'Advanced Programming Techniques', 103)
                                                           *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."MODULE"."TITLE" (actual: 
31, maximum: 25) 


SQL> INSERT INTO Module VALUES (401, 'Programming Fundamentals', 4, 'Introduction to Program', 101);

1 row created.

SQL> INSERT INTO Module VALUES (402, 'Data Structures', 4, 'Introduction to Data', 101);

1 row created.

SQL> INSERT INTO Module VALUES (403, 'Business Management', 3, 'Business Management', 102);
INSERT INTO Module VALUES (403, 'Business Management', 3, 'Business Management', 102)
*
ERROR at line 1:
ORA-00001: unique constraint (PRATIKSHYA.SYS_C007292) violated 


SQL> INSERT INTO Module VALUES (404, 'Discrete Mathematics', 4, 'Maths for Computing', 103);
INSERT INTO Module VALUES (404, 'Discrete Mathematics', 4, 'Maths for Computing', 103)
*
ERROR at line 1:
ORA-00001: unique constraint (PRATIKSHYA.SYS_C007292) violated 


SQL> INSERT INTO Module VALUES (405, 'Project Management', 3, 'Managing Projects', 102);

1 row created.

SQL> INSERT INTO Module VALUES (406, 'Database', 4, 'Database Design', 104);

1 row created.

SQL> INSERT INTO Module VALUES (407, 'Advanced Programming', 4, 'Advanced Programming', 103);

1 row created.

SQL> INSERT INTO Announcement VALUES (501, 'Class Schedule', 'The class will be held every Monday.', '10-January-2024', 401);

1 row created.

SQL> INSERT INTO Announcement VALUES (502, 'Project Deadline', 'Project submission due on 25th March.', '01-February-2024', 402);

1 row created.

SQL> INSERT INTO Announcement VALUES (503, 'Assignment 1', 'Assignment 1 is due next week.', '15-February-2024', 403);

1 row created.

SQL> INSERT INTO Announcement VALUES (504, 'Exam Schedule', 'Final exam schedule released.', '01-March-2024', 404);

1 row created.

SQL> INSERT INTO Announcement VALUES (505, 'Important Update', 'Assignment guidelines updated.', '01-April-2024', 405);

1 row created.

SQL> INSERT INTO Announcement VALUES (506, 'Semester Break', 'Semester break starts from next week.', '01-May-2024', 406);

1 row created.

SQL> INSERT INTO Announcement VALUES (507, 'Guest Lecture', 'A guest lecture on advanced programming techniques.', '01-June-2024', 407);
INSERT INTO Announcement VALUES (507, 'Guest Lecture', 'A guest lecture on advanced programming techniques.', '01-June-2024', 407)
                                                       *
ERROR at line 1:
ORA-12899: value too large for column "PRATIKSHYA"."ANNOUNCEMENT"."CONTENT" 
(actual: 51, maximum: 50) 


SQL> INSERT INTO Announcement VALUES (507, 'Guest Lecture', 'A guest lecture on advanced programming.', '01-June-2024', 407);

1 row created.

SQL> INSERT INTO Assessment VALUES (601, 'Midterm Exam', '01-June-2024', 40.0, 401);

1 row created.

SQL> INSERT INTO Assessment VALUES (602, 'Final Exam', '15-August-2024', 60.0, 402);

1 row created.

SQL> INSERT INTO Assessment VALUES (603, 'Quiz 1', '10-April-2024', 20.0, 403);

1 row created.

SQL> INSERT INTO Assessment VALUES (604, 'Lab Assignment', '25-May-2024', 50.0, 404);

1 row created.

SQL> INSERT INTO Assessment VALUES (605, 'Presentation', '10-July-2024', 30.0, 405);

1 row created.

SQL> INSERT INTO Assessment VALUES (606, 'Project Report', '20-June-2024', 40.0, 406);

1 row created.

SQL> INSERT INTO Assessment VALUES (607, 'Class Participation', '30-May-2024', 10.0, 407);

1 row created.

SQL> INSERT INTO Resources VALUES (701, 'Lecture Slides', 'PDF', 60, 401);

1 row created.

SQL> INSERT INTO Resources VALUES (702, 'Lab Manual', 'PDF', 120, 402);

1 row created.

SQL> INSERT INTO Resources VALUES (703, 'Case Study', 'Document', 180, 403);

1 row created.

SQL> INSERT INTO Resources VALUES (704, 'Tutorial Video', 'Video', 90, 404);

1 row created.

SQL> INSERT INTO Resources VALUES (705, 'Assignment Guidelines', 'Document', 30, 405);

1 row created.

SQL> INSERT INTO Resources VALUES (706, 'Research Paper', 'PDF', 200, 406);

1 row created.

SQL> INSERT INTO Resources VALUES (707, 'Lecture Recording', 'Video', 150, 407);

1 row created.

SQL> INSERT INTO Result VALUES (801, 85.0, 'Midterm Exam', 201, 601);

1 row created.

SQL> INSERT INTO Result VALUES (802, 70.0, 'Final Exam', 202, 602);

1 row created.

SQL> INSERT INTO Result VALUES (803, 95.0, 'Quiz 1', 203, 603);

1 row created.

SQL> INSERT INTO Result VALUES (804, 88.0, 'Lab Assignment', 204, 604);

1 row created.

SQL> INSERT INTO Result VALUES (805, 90.0, 'Presentation', 205, 605);

1 row created.

SQL> INSERT INTO Result VALUES (806, 92.0, 'Project Report', 206, 606);

1 row created.

SQL> INSERT INTO Result VALUES (807, 87.0, 'Class Participation', 207, 607);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (201, 401, 601);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (202, 402, 602);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (203, 403, 603);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (204, 404, 604);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (205, 405, 605);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (206, 406, 606);

1 row created.

SQL> INSERT INTO StudentModuleAssessment VALUES (207, 407, 607);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (201, 401, 701);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (202, 402, 702);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (203, 403, 703);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (204, 404, 704);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (205, 405, 705);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (206, 406, 706);

1 row created.

SQL> INSERT INTO StudentModuleResource VALUES (207, 407, 707);

1 row created.

SQL> INSERT INTO StudentModule VALUES (201, 401, 101);

1 row created.

SQL> INSERT INTO StudentModule VALUES (202, 402, 101);

1 row created.

SQL> INSERT INTO StudentModule VALUES (203, 403, 102);

1 row created.

SQL> INSERT INTO StudentModule VALUES (204, 404, 103);

1 row created.

SQL> INSERT INTO StudentModule VALUES (205, 405, 101);

1 row created.

SQL> INSERT INTO StudentModule VALUES (206, 406, 102);

1 row created.

SQL> INSERT INTO StudentModule VALUES (207, 407, 103);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (201, 401, 301);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (202, 402, 302);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (203, 403, 303);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (204, 404, 304);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (205, 405, 305);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (206, 406, 306);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (207, 407, 307);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (201, 401, 308);

1 row created.

SQL> INSERT INTO StudentModuleTeacher VALUES (202, 402, 308);

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (501, 401, 301, '10-January-2024', 'Class Schedule', 'The class will be held every Monday.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (502, 402, 302, '01-February-2024', 'Project Deadline', 'Project due on 25th March.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (503, 403, 303, '15-February-2024', 'Assignment 1', 'Assignment 1 is due next week.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (504, 404, 304, '01-March-2024', 'Exam Schedule', 'Final exam schedule released.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (505, 405, 305, '01-April-2024', 'Important Update', 'Assignment guidelines updated.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (506, 406, 306, '01-May-2024', 'Semester Break', 'Semester break starts from next week.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (507, 407, 307, '01-June-2024', 'Guest Lecture', 'A lecture on programming techniques.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (508, 401, 308, '15-January-2024', 'New Lecture Notes', 'Lecture notes have been uploaded.');

1 row created.

SQL> INSERT INTO ModuleAnnouncement VALUES (509, 402, 308, '10-February', 'Guest Speaker', 'Guest speaker coming next week.');
INSERT INTO ModuleAnnouncement VALUES (509, 402, 308, '10-February', 'Guest Speaker', 'Guest speaker coming next week.')
                                                      *
ERROR at line 1:
ORA-01861: literal does not match format string 


SQL> SELECT * FROM Program;

 PROGRAMID PROGRAMNAME                                                          
---------- -------------------------                                            
DESCRIPTION                                          DURATION                   
-------------------------------------------------- ----------                   
PROGRAMLEVEL              ENDDATE                                               
------------------------- ---------                                             
       101 Computer Science                                                     
BSc in Computer Science                                     3                   
Undergraduate             30-JUN-26                                             
                                                                                
       102 Business Management                                                  
BBA in Business Management                                  3                   
Undergraduate             30-JUN-26                                             

 PROGRAMID PROGRAMNAME                                                          
---------- -------------------------                                            
DESCRIPTION                                          DURATION                   
-------------------------------------------------- ----------                   
PROGRAMLEVEL              ENDDATE                                               
------------------------- ---------                                             
                                                                                
       103 Mathematics                                                          
BSc in Mathematics                                          3                   
Undergraduate             30-JUN-26                                             
                                                                                
       104 Engineering                                                          
BTech in Engineering                                        4                   

 PROGRAMID PROGRAMNAME                                                          
---------- -------------------------                                            
DESCRIPTION                                          DURATION                   
-------------------------------------------------- ----------                   
PROGRAMLEVEL              ENDDATE                                               
------------------------- ---------                                             
Undergraduate             30-JUN-27                                             
                                                                                
       105 Information Technology                                               
BSc in IT                                                   3                   
Undergraduate             30-JUN-26                                             
                                                                                
       106 Electrical Engineering                                               

 PROGRAMID PROGRAMNAME                                                          
---------- -------------------------                                            
DESCRIPTION                                          DURATION                   
-------------------------------------------------- ----------                   
PROGRAMLEVEL              ENDDATE                                               
------------------------- ---------                                             
BTech in Electrical Engineering                             4                   
Undergraduate             30-JUN-27                                             
                                                                                
       107 Data Science                                                         
BSc in Data Science                                         3                   
Undergraduate             30-JUN-26                                             
                                                                                

7 rows selected.

SQL> SET PAGESIZE 50
SQL> SET LINESIZE 50;
SQL> SELECT * FROM Program;

 PROGRAMID PROGRAMNAME                            
---------- -------------------------              
DESCRIPTION                                       
--------------------------------------------------
  DURATION PROGRAMLEVEL              ENDDATE      
---------- ------------------------- ---------    
       101 Computer Science                       
BSc in Computer Science                           
         3 Undergraduate             30-JUN-26    
                                                  
       102 Business Management                    
BBA in Business Management                        
         3 Undergraduate             30-JUN-26    
                                                  
       103 Mathematics                            
BSc in Mathematics                                
         3 Undergraduate             30-JUN-26    
                                                  
       104 Engineering                            
BTech in Engineering                              
         4 Undergraduate             30-JUN-27    
                                                  
       105 Information Technology                 
BSc in IT                                         
         3 Undergraduate             30-JUN-26    
                                                  
       106 Electrical Engineering                 
BTech in Electrical Engineering                   
         4 Undergraduate             30-JUN-27    
                                                  
       107 Data Science                           
BSc in Data Science                               
         3 Undergraduate             30-JUN-26    
                                                  

7 rows selected.

SQL> SET PAGESIZE 500
SQL> SET LINESIZE 500;
SQL> SELECT * FROM Program;

 PROGRAMID PROGRAMNAME               DESCRIPTION                                          DURATION PROGRAMLEVEL              ENDDATE                                                                                                                                                                                                                                                                                                                                                                                
---------- ------------------------- -------------------------------------------------- ---------- ------------------------- ---------                                                                                                                                                                                                                                                                                                                                                                              
       101 Computer Science          BSc in Computer Science                                     3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       102 Business Management       BBA in Business Management                                  3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       103 Mathematics               BSc in Mathematics                                          3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       104 Engineering               BTech in Engineering                                        4 Undergraduate             30-JUN-27                                                                                                                                                                                                                                                                                                                                                                              
       105 Information Technology    BSc in IT                                                   3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       106 Electrical Engineering    BTech in Electrical Engineering                             4 Undergraduate             30-JUN-27                                                                                                                                                                                                                                                                                                                                                                              
       107 Data Science              BSc in Data Science                                         3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              

7 rows selected.

SQL> SELECT * FROM Student;

 STUDENTID FIRSTNAME                 LASTNAME                  EMAIL                          ENROLLMEN ADDRESS                                             PROGRAMID                                                                                                                                                                                                                                                                                                                                               
---------- ------------------------- ------------------------- ------------------------------ --------- -------------------------------------------------- ----------                                                                                                                                                                                                                                                                                                                                               
       201 Amit                      Shrestha                  amit@gmail.com                 01-AUG-24 Kathmandu, Nepal                                          101                                                                                                                                                                                                                                                                                                                                               
       202 Sita                      Thapa                     sita@gmail.com                 01-AUG-24 Pokhara, Nepal                                            102                                                                                                                                                                                                                                                                                                                                               
       203 Hari                      Poudel                    hari@gmail.com                 01-AUG-24 Lalitpur, Nepal                                           103                                                                                                                                                                                                                                                                                                                                               
       204 Nisha                     Gautam                    nisha@gmail.com                01-AUG-24 Bhaktapur, Nepal                                          104                                                                                                                                                                                                                                                                                                                                               
       205 Ravi                      Bhandari                  ravi@gmail.com                 01-AUG-24 Chitwan, Nepal                                            101                                                                                                                                                                                                                                                                                                                                               
       206 Maya                      Sharma                    maya@gmail.com                 01-AUG-24 Biratnagar, Nepal                                         102                                                                                                                                                                                                                                                                                                                                               
       207 Puja                      KC                        puja@gmail.com                 01-AUG-24 Dhulikhel, Nepal                                          103                                                                                                                                                                                                                                                                                                                                               

7 rows selected.

SQL> SELECT * FROM Teacher;

 TEACHERID TEACHERFIRSTNAME          TEACHERLASTNAME           TEACHEREMAIL                   DEPARTMENT                PHONENUMBE                                                                                                                                                                                                                                                                                                                                                                                  
---------- ------------------------- ------------------------- ------------------------------ ------------------------- ----------                                                                                                                                                                                                                                                                                                                                                                                  
       301 Ramesh                    Nepal                     ramesh@gmail.com               Computer Science          9812345678                                                                                                                                                                                                                                                                                                                                                                                  
       302 Gita                      Rai                       gita@gmail.com                 Business                  9823456789                                                                                                                                                                                                                                                                                                                                                                                  
       303 Suman                     Shrestha                  suman@gmail.com                Mathematics               9834567890                                                                                                                                                                                                                                                                                                                                                                                  
       304 Pooja                     Maharjan                  pooja@gmail.com                Engineering               9845678901                                                                                                                                                                                                                                                                                                                                                                                  
       305 Prakash                   Thapa                     prakash@gmail.com              Computer Science          9856789012                                                                                                                                                                                                                                                                                                                                                                                  
       306 Madhavi                   Joshi                     madhavi@gmail.com              Business                  9867890123                                                                                                                                                                                                                                                                                                                                                                                  
       307 Binod                     Khadka                    binod@gmail.com                Mathematics               9878901234                                                                                                                                                                                                                                                                                                                                                                                  
       308 Sita                      Sharma                    sita.sharma@gmail.com          Computer Science          9889012345                                                                                                                                                                                                                                                                                                                                                                                  

8 rows selected.

SQL> SELECT * FROM Module;

  MODULEID MODULENAME                   CREDITS TITLE                      PROGRAMID                                                                                                                                                                                                                                                                                                                                                                                                                                
---------- ------------------------- ---------- ------------------------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                
       403 Business Management                3 Basic Business Management        102                                                                                                                                                                                                                                                                                                                                                                                                                                
       404 Discrete Mathematics               4 Mathematics for Computing        103                                                                                                                                                                                                                                                                                                                                                                                                                                
       401 Programming Fundamentals           4 Introduction to Program          101                                                                                                                                                                                                                                                                                                                                                                                                                                
       402 Data Structures                    4 Introduction to Data             101                                                                                                                                                                                                                                                                                                                                                                                                                                
       405 Project Management                 3 Managing Projects                102                                                                                                                                                                                                                                                                                                                                                                                                                                
       406 Database                           4 Database Design                  104                                                                                                                                                                                                                                                                                                                                                                                                                                
       407 Advanced Programming               4 Advanced Programming             103                                                                                                                                                                                                                                                                                                                                                                                                                                

7 rows selected.

SQL> SELECT * FROM Announcement;

ANNOUNCEMENTID ANNOUNCEMENTTITLE         CONTENT                                            ANNOUNCEM   MODULEID                                                                                                                                                                                                                                                                                                                                                                                                    
-------------- ------------------------- -------------------------------------------------- --------- ----------                                                                                                                                                                                                                                                                                                                                                                                                    
           501 Class Schedule            The class will be held every Monday.               10-JAN-24        401                                                                                                                                                                                                                                                                                                                                                                                                    
           502 Project Deadline          Project submission due on 25th March.              01-FEB-24        402                                                                                                                                                                                                                                                                                                                                                                                                    
           503 Assignment 1              Assignment 1 is due next week.                     15-FEB-24        403                                                                                                                                                                                                                                                                                                                                                                                                    
           504 Exam Schedule             Final exam schedule released.                      01-MAR-24        404                                                                                                                                                                                                                                                                                                                                                                                                    
           505 Important Update          Assignment guidelines updated.                     01-APR-24        405                                                                                                                                                                                                                                                                                                                                                                                                    
           506 Semester Break            Semester break starts from next week.              01-MAY-24        406                                                                                                                                                                                                                                                                                                                                                                                                    
           507 Guest Lecture             A guest lecture on advanced programming.           01-JUN-24        407                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> SELECT * FROM Assessment;

ASSESSMENTID ASSESSMENTTITLE           ASSESSMEN  WEIGHTAGE   MODULEID                                                                                                                                                                                                                                                                                                                                                                                                                                              
------------ ------------------------- --------- ---------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                              
         601 Midterm Exam              01-JUN-24         40        401                                                                                                                                                                                                                                                                                                                                                                                                                                              
         602 Final Exam                15-AUG-24         60        402                                                                                                                                                                                                                                                                                                                                                                                                                                              
         603 Quiz 1                    10-APR-24         20        403                                                                                                                                                                                                                                                                                                                                                                                                                                              
         604 Lab Assignment            25-MAY-24         50        404                                                                                                                                                                                                                                                                                                                                                                                                                                              
         605 Presentation              10-JUL-24         30        405                                                                                                                                                                                                                                                                                                                                                                                                                                              
         606 Project Report            20-JUN-24         40        406                                                                                                                                                                                                                                                                                                                                                                                                                                              
         607 Class Participation       30-MAY-24         10        407                                                                                                                                                                                                                                                                                                                                                                                                                                              

7 rows selected.

SQL> SELECT * FROM Resources;

RESOURCEID RESOURCETITLE             RESOURCETYPE              RESOURCEDURATION   MODULEID                                                                                                                                                                                                                                                                                                                                                                                                                          
---------- ------------------------- ------------------------- ---------------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                          
       701 Lecture Slides            PDF                                     60        401                                                                                                                                                                                                                                                                                                                                                                                                                          
       702 Lab Manual                PDF                                    120        402                                                                                                                                                                                                                                                                                                                                                                                                                          
       703 Case Study                Document                               180        403                                                                                                                                                                                                                                                                                                                                                                                                                          
       704 Tutorial Video            Video                                   90        404                                                                                                                                                                                                                                                                                                                                                                                                                          
       705 Assignment Guidelines     Document                                30        405                                                                                                                                                                                                                                                                                                                                                                                                                          
       706 Research Paper            PDF                                    200        406                                                                                                                                                                                                                                                                                                                                                                                                                          
       707 Lecture Recording         Video                                  150        407                                                                                                                                                                                                                                                                                                                                                                                                                          

7 rows selected.

SQL> SELECT * FROM Result;

  RESULTID TOTALMARKS COMPONENTS                                          STUDENTID ASSESSMENTID                                                                                                                                                                                                                                                                                                                                                                                                                    
---------- ---------- -------------------------------------------------- ---------- ------------                                                                                                                                                                                                                                                                                                                                                                                                                    
       801         85 Midterm Exam                                              201          601                                                                                                                                                                                                                                                                                                                                                                                                                    
       802         70 Final Exam                                                202          602                                                                                                                                                                                                                                                                                                                                                                                                                    
       803         95 Quiz 1                                                    203          603                                                                                                                                                                                                                                                                                                                                                                                                                    
       804         88 Lab Assignment                                            204          604                                                                                                                                                                                                                                                                                                                                                                                                                    
       805         90 Presentation                                              205          605                                                                                                                                                                                                                                                                                                                                                                                                                    
       806         92 Project Report                                            206          606                                                                                                                                                                                                                                                                                                                                                                                                                    
       807         87 Class Participation                                       207          607                                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> SELECT * FROM StudentModuleAssessment;

 STUDENTID   MODULEID ASSESSMENTID                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
---------- ---------- ------------                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       201        401          601                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       202        402          602                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       203        403          603                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       204        404          604                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       205        405          605                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       206        406          606                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
       207        407          607                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  

7 rows selected.

SQL> SELECT * FROM StudentModuleResource;

 STUDENTID   MODULEID RESOURCEID                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
---------- ---------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       201        401        701                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       202        402        702                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       203        403        703                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       204        404        704                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       205        405        705                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       206        406        706                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       207        407        707                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> SELECT * FROM StudentModule;

 STUDENTID   MODULEID  PROGRAMID                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
---------- ---------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       201        401        101                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       202        402        101                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       203        403        102                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       204        404        103                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       205        405        101                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       206        406        102                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       207        407        103                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> SELECT * FROM StudentModuleTeacher;

 STUDENTID   MODULEID  TEACHERID                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
---------- ---------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       201        401        301                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       202        402        302                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       203        403        303                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       204        404        304                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       205        405        305                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       206        406        306                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       207        407        307                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       201        401        308                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
       202        402        308                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    

9 rows selected.

SQL> SELECT * FROM ModuleAnnouncement;

ANNOUNCEMENTID   MODULEID  TEACHERID ANNOUNCEM ANNOUNCEMENTTITLE         ANNOUNCEMENTCONTENT                                                                                                                                                                                                                                                                                                                                                                                                                        
-------------- ---------- ---------- --------- ------------------------- --------------------------------------------------                                                                                                                                                                                                                                                                                                                                                                                         
           501        401        301 10-JAN-24 Class Schedule            The class will be held every Monday.                                                                                                                                                                                                                                                                                                                                                                                                       
           502        402        302 01-FEB-24 Project Deadline          Project due on 25th March.                                                                                                                                                                                                                                                                                                                                                                                                                 
           503        403        303 15-FEB-24 Assignment 1              Assignment 1 is due next week.                                                                                                                                                                                                                                                                                                                                                                                                             
           504        404        304 01-MAR-24 Exam Schedule             Final exam schedule released.                                                                                                                                                                                                                                                                                                                                                                                                              
           505        405        305 01-APR-24 Important Update          Assignment guidelines updated.                                                                                                                                                                                                                                                                                                                                                                                                             
           506        406        306 01-MAY-24 Semester Break            Semester break starts from next week.                                                                                                                                                                                                                                                                                                                                                                                                      
           507        407        307 01-JUN-24 Guest Lecture             A lecture on programming techniques.                                                                                                                                                                                                                                                                                                                                                                                                       
           508        401        308 15-JAN-24 New Lecture Notes         Lecture notes have been uploaded.                                                                                                                                                                                                                                                                                                                                                                                                          

8 rows selected.

SQL> COMMIT;

Commit complete.

SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Excellent performance, keep it up'
  3  WHERE ResultID = 801;
SET Grade = 'A', Feedback = 'Excellent performance, keep it up'
                 *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B', Feedback = 'Good work, but room for improvement'
  3  WHERE ResultID = 802;
SET Grade = 'B', Feedback = 'Good work, but room for improvement'
                 *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Outstanding performance'
  3  WHERE ResultID = 803;
SET Grade = 'A+', Feedback = 'Outstanding performance'
                  *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A-', Feedback = 'Very good, but could be more detailed'
  3  WHERE ResultID = 804;
SET Grade = 'A-', Feedback = 'Very good, but could be more detailed'
                  *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Great presentation, very clear'
  3  WHERE ResultID = 805;
SET Grade = 'A', Feedback = 'Great presentation, very clear'
                 *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Excellent project, well-researched and presented'
  3  WHERE ResultID = 806;
SET Grade = 'A+', Feedback = 'Excellent project, well-researched and presented'
                  *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B+', Feedback = 'Good participation, more involvement in discussions could help'
  3  WHERE ResultID = 807;
SET Grade = 'B+', Feedback = 'Good participation, more involvement in discussions could help'
                  *
ERROR at line 2:
ORA-00904: "FEEDBACK": invalid identifier 


SQL> ALTER TABLE Result
  2  ADD Grade VARCHAR(5);

Table altered.

SQL> 
SQL> ALTER TABLE Result
  2  ADD Feedback VARCHAR(50);

Table altered.

SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Excellent performance, keep it up'
  3  WHERE ResultID = 801;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B', Feedback = 'Good work, but room for improvement'
  3  WHERE ResultID = 802;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Outstanding performance'
  3  WHERE ResultID = 803;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A-', Feedback = 'Very good, but could be more detailed'
  3  WHERE ResultID = 804;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Great presentation, very clear'
  3  WHERE ResultID = 805;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Excellent project, well-researched and presented'
  3  WHERE ResultID = 806;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B+', Feedback = 'Good participation, more involvement in discussions could help'
  3  WHERE ResultID = 807;
SET Grade = 'B+', Feedback = 'Good participation, more involvement in discussions could help'
                             *
ERROR at line 2:
ORA-12899: value too large for column "PRATIKSHYA"."RESULT"."FEEDBACK" (actual: 62, maximum: 50) 


SQL> UPDATE Result
  2  SET Grade = 'B+', Feedback = 'Good participation, more involvement in discussions could help'
  3  WHERE ResultID = 807;dback =
  4  
SQL> UPDATE Result
  2  SET Grade = 'B+', Feedback = 'Good participation'
  3  WHERE ResultID = 807;

1 row updated.

SQL> DESCRIBE Result;
 Name                                                                                                                                                                                                                                                                                                  Null?    Type
 ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 RESULTID                                                                                                                                                                                                                                                                                              NOT NULL NUMBER(38)
 TOTALMARKS                                                                                                                                                                                                                                                                                            NOT NULL NUMBER(38)
 COMPONENTS                                                                                                                                                                                                                                                                                            NOT NULL VARCHAR2(50)
 STUDENTID                                                                                                                                                                                                                                                                                                      NUMBER(38)
 ASSESSMENTID                                                                                                                                                                                                                                                                                                   NUMBER(38)
 GRADE                                                                                                                                                                                                                                                                                                          VARCHAR2(5)
 FEEDBACK                                                                                                                                                                                                                                                                                                       VARCHAR2(50)

SQL> SET PAGESIZE 500
SQL> SET LINESIZE 500;
SQL> DESCRIBE Result;
 Name                                                                                                                                                                                                                                                                                                  Null?    Type
 ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 RESULTID                                                                                                                                                                                                                                                                                              NOT NULL NUMBER(38)
 TOTALMARKS                                                                                                                                                                                                                                                                                            NOT NULL NUMBER(38)
 COMPONENTS                                                                                                                                                                                                                                                                                            NOT NULL VARCHAR2(50)
 STUDENTID                                                                                                                                                                                                                                                                                                      NUMBER(38)
 ASSESSMENTID                                                                                                                                                                                                                                                                                                   NUMBER(38)
 GRADE                                                                                                                                                                                                                                                                                                          VARCHAR2(5)
 FEEDBACK                                                                                                                                                                                                                                                                                                       VARCHAR2(50)

SQL> ALTER TABLE Result
  2  ADD Grade VARCHAR(5) NOT NULL;
ADD Grade VARCHAR(5) NOT NULL
    *
ERROR at line 2:
ORA-01430: column being added already exists in table 


SQL> 
SQL> ALTER TABLE Result
  2  ADD Feedback VARCHAR(50) NOT NULL;
ADD Feedback VARCHAR(50) NOT NULL
    *
ERROR at line 2:
ORA-01430: column being added already exists in table 


SQL> ALTER TABLE Result
  2  DROP COLUMN Grade;

Table altered.

SQL> 
SQL> ALTER TABLE Result
  2  DROP COLUMN Feedback;

Table altered.

SQL> ALTER TABLE Result
  2  ADD Grade VARCHAR(5) NOT NULL;
ALTER TABLE Result
            *
ERROR at line 1:
ORA-01758: table must be empty to add mandatory (NOT NULL) column 


SQL> 
SQL> ALTER TABLE Result
  2  ADD Feedback VARCHAR(50) NOT NULL;
ALTER TABLE Result
            *
ERROR at line 1:
ORA-01758: table must be empty to add mandatory (NOT NULL) column 


SQL> COMMIT;

Commit complete.

SQL> ALTER TABLE Result
  2  ADD Grade VARCHAR(5) NOT NULL;
ALTER TABLE Result
            *
ERROR at line 1:
ORA-01758: table must be empty to add mandatory (NOT NULL) column 


SQL> 
SQL> ALTER TABLE Result
  2  ADD Feedback VARCHAR(50) NOT NULL;
ALTER TABLE Result
            *
ERROR at line 1:
ORA-01758: table must be empty to add mandatory (NOT NULL) column 


SQL> ALTER TABLE Result
  2  ADD Grade VARCHAR(5);

Table altered.

SQL> 
SQL> ALTER TABLE Result
  2  ADD Feedback VARCHAR(50);

Table altered.

SQL> SELECT * FROM Result;

  RESULTID TOTALMARKS COMPONENTS                                          STUDENTID ASSESSMENTID GRADE FEEDBACK                                                                                                                                                                                                                                                                                                                                                                                                     
---------- ---------- -------------------------------------------------- ---------- ------------ ----- --------------------------------------------------                                                                                                                                                                                                                                                                                                                                                           
       801         85 Midterm Exam                                              201          601                                                                                                                                                                                                                                                                                                                                                                                                                    
       802         70 Final Exam                                                202          602                                                                                                                                                                                                                                                                                                                                                                                                                    
       803         95 Quiz 1                                                    203          603                                                                                                                                                                                                                                                                                                                                                                                                                    
       804         88 Lab Assignment                                            204          604                                                                                                                                                                                                                                                                                                                                                                                                                    
       805         90 Presentation                                              205          605                                                                                                                                                                                                                                                                                                                                                                                                                    
       806         92 Project Report                                            206          606                                                                                                                                                                                                                                                                                                                                                                                                                    
       807         87 Class Participation                                       207          607                                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Excellent performance, keep it up'
  3  WHERE ResultID = 801;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B', Feedback = 'Good work, but room for improvement'
  3  WHERE ResultID = 802;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Outstanding performance'
  3  WHERE ResultID = 803;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A-', Feedback = 'Very good, but could be more detailed'
  3  WHERE ResultID = 804;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A', Feedback = 'Great presentation, very clear'
  3  WHERE ResultID = 805;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'A+', Feedback = 'Excellent project, well-researched and presented'
  3  WHERE ResultID = 806;

1 row updated.

SQL> 
SQL> UPDATE Result
  2  SET Grade = 'B+', Feedback = 'Good participation'
  3  WHERE ResultID = 807;

1 row updated.

SQL> DESCRIBE Result;
 Name                                                                                                                                                                                                                                                                                                  Null?    Type
 ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 RESULTID                                                                                                                                                                                                                                                                                              NOT NULL NUMBER(38)
 TOTALMARKS                                                                                                                                                                                                                                                                                            NOT NULL NUMBER(38)
 COMPONENTS                                                                                                                                                                                                                                                                                            NOT NULL VARCHAR2(50)
 STUDENTID                                                                                                                                                                                                                                                                                                      NUMBER(38)
 ASSESSMENTID                                                                                                                                                                                                                                                                                                   NUMBER(38)
 GRADE                                                                                                                                                                                                                                                                                                          VARCHAR2(5)
 FEEDBACK                                                                                                                                                                                                                                                                                                       VARCHAR2(50)

SQL> 
SQL> 
SQL> 
SQL> 
SQL> 
SQL> 
SQL> 
SQL> 
SQL> SELECT * FROM Result;

  RESULTID TOTALMARKS COMPONENTS                                          STUDENTID ASSESSMENTID GRADE FEEDBACK                                                                                                                                                                                                                                                                                                                                                                                                     
---------- ---------- -------------------------------------------------- ---------- ------------ ----- --------------------------------------------------                                                                                                                                                                                                                                                                                                                                                           
       801         85 Midterm Exam                                              201          601 A     Excellent performance, keep it up                                                                                                                                                                                                                                                                                                                                                                            
       802         70 Final Exam                                                202          602 B     Good work, but room for improvement                                                                                                                                                                                                                                                                                                                                                                          
       803         95 Quiz 1                                                    203          603 A+    Outstanding performance                                                                                                                                                                                                                                                                                                                                                                                      
       804         88 Lab Assignment                                            204          604 A-    Very good, but could be more detailed                                                                                                                                                                                                                                                                                                                                                                        
       805         90 Presentation                                              205          605 A     Great presentation, very clear                                                                                                                                                                                                                                                                                                                                                                               
       806         92 Project Report                                            206          606 A+    Excellent project, well-researched and presented                                                                                                                                                                                                                                                                                                                                                             
       807         87 Class Participation                                       207          607 B+    Good participation                                                                                                                                                                                                                                                                                                                                                                                           

7 rows selected.

SQL> 
SQL> 
SQL> 
SQL> SELECT * FROM Program;

 PROGRAMID PROGRAMNAME               DESCRIPTION                                          DURATION PROGRAMLEVEL              ENDDATE                                                                                                                                                                                                                                                                                                                                                                                
---------- ------------------------- -------------------------------------------------- ---------- ------------------------- ---------                                                                                                                                                                                                                                                                                                                                                                              
       101 Computer Science          BSc in Computer Science                                     3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       102 Business Management       BBA in Business Management                                  3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       103 Mathematics               BSc in Mathematics                                          3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       104 Engineering               BTech in Engineering                                        4 Undergraduate             30-JUN-27                                                                                                                                                                                                                                                                                                                                                                              
       105 Information Technology    BSc in IT                                                   3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              
       106 Electrical Engineering    BTech in Electrical Engineering                             4 Undergraduate             30-JUN-27                                                                                                                                                                                                                                                                                                                                                                              
       107 Data Science              BSc in Data Science                                         3 Undergraduate             30-JUN-26                                                                                                                                                                                                                                                                                                                                                                              

7 rows selected.

SQL> 
SQL> 
SQL> SELECT
  2      Program.ProgramName AS Program,
  3      COUNT(Student.StudentID) AS TotalStudents
  4  FROM
  5      Program
  6  LEFT JOIN
  7      Student ON Program.ProgramID = Student.ProgramID
  8  GROUP BY
  9      Program.ProgramName
 10  ORDER BY
 11      TotalStudents DESC;

PROGRAM                   TOTALSTUDENTS                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
------------------------- -------------                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Mathematics                           2                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Computer Science                      2                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Business Management                   2                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Engineering                           1                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Data Science                          0                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Information Technology                0                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Electrical Engineering                0                                                                                                                                                                                                                                                                                                                                                                                                                                                                             

7 rows selected.

SQL> SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS Date,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Specific Module Name'
 14  ORDER BY
 15      Announcement.AnnouncementDate;
    Announcement.AnnouncementDate AS Date,
                                     *
ERROR at line 4:
ORA-00923: FROM keyword not found where expected 


SQL>    SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS DATE,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Specific Module Name'
 14  ORDER BY
 15      Announcement.AnnouncementDate;
    Announcement.AnnouncementDate AS DATE,
                                     *
ERROR at line 4:
ORA-00923: FROM keyword not found where expected 


SQL> SELECT
  2      Module.ModuleName AS Module,
  3      COUNT(Resource.ResourceID) AS TotalResources
  4  FROM
  5      Module
  6  LEFT JOIN
  7      Resource ON Module.ModuleID = Resource.ModuleID
  8  WHERE
  9      Module.ModuleName LIKE 'D%'
 10  GROUP BY
 11      Module.ModuleName;
    COUNT(Resource.ResourceID) AS TotalResources
          *
ERROR at line 3:
ORA-00936: missing expression 


SQL> SELECT ModuleAnnouncement.Announcement
  2  FROM ModuleAnnouncement
  3  WHERE ModuleAnnouncement.Date BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
  4                                    AND TO_DATE('2024-05-28', 'YYYY-MM-DD');
WHERE ModuleAnnouncement.Date BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
                         *
ERROR at line 3:
ORA-01747: invalid user.table.column, table.column, or column specification 


SQL> SELECT
  2      Module.ModuleName AS Module,
  3      COUNT(Resource.ResourceID) AS TotalResources
  4  FROM
  5      Module
  6  LEFT JOIN
  7      Resource ON Module.ModuleID = Resource.ModuleID
  8  WHERE
  9      Module.ModuleName LIKE 'D%'
 10  GROUP BY
 11      Module.ModuleName;
    COUNT(Resource.ResourceID) AS TotalResources
          *
ERROR at line 3:
ORA-00936: missing expression 


SQL> 
SQL> SELECT
  2      Module.ModuleName AS Module,
  3      COUNT(Resources.ResourceID) AS TotalResources
  4  FROM
  5      Module
  6  LEFT JOIN
  7      Resource ON Module.ModuleID = Resource.ModuleID
  8  WHERE
  9      Module.ModuleName LIKE 'D%'
 10  GROUP BY
 11      Module.ModuleName;
    Resource ON Module.ModuleID = Resource.ModuleID
    *
ERROR at line 7:
ORA-00903: invalid table name 


SQL> SELECT
  2      Module.ModuleName AS Module,
  3      COUNT(Resources.ResourceID) AS TotalResources
  4  FROM
  5      Module
  6  LEFT JOIN
  7      Resources ON Module.ModuleID = Resource.ModuleID
  8  WHERE
  9      Module.ModuleName LIKE 'D%'
 10  GROUP BY
 11      Module.ModuleName;
    Resources ON Module.ModuleID = Resource.ModuleID
                                   *
ERROR at line 7:
ORA-00936: missing expression 


SQL> SELECT
  2      Module.ModuleName AS Module,
  3      COUNT(Resources.ResourceID) AS TotalResources
  4  FROM
  5      Module
  6  LEFT JOIN
  7      Resources ON Module.ModuleID = Resources.ModuleID
  8  WHERE
  9      Module.ModuleName LIKE 'D%'
 10  GROUP BY
 11      Module.ModuleName;

MODULE                    TOTALRESOURCES                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
------------------------- --------------                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
Data Structures                        1                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
Discrete Mathematics                   1                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
Database                               1                                                                                                                                                                                                                                                                                                                                                                                                                                                                            

SQL> SELECT
  2      Student.FirstName,
  3      Student.LastName,
  4      Program.ProgramName,
  5      Module.ModuleName
  6  FROM
  7      Student
  8  JOIN
  9      Program ON Student.ProgramID = Program.ProgramID
 10  JOIN
 11      StudentModule ON Student.StudentID = StudentModule.StudentID
 12  JOIN
 13      Module ON StudentModule.ModuleID = Module.ModuleID
 14  LEFT JOIN
 15      Assessment ON Module.ModuleID = Assessment.ModuleID
 16  LEFT JOIN
 17      Result ON Assessment.AssessmentID = Result.AssessmentID AND Result.StudentID = Student.StudentID
 18  WHERE
 19      Result.AssessmentID IS NULL;

no rows selected

SQL> SELECT
  2      Teacher.FirstName,
  3      Teacher.LastName,
  4      COUNT(DISTINCT StudentModuleTeacher.ModuleID) AS TotalModules
  5  FROM
  6      Teacher
  7  JOIN
  8      StudentModuleTeacher ON Teacher.TeacherID = StudentModuleTeacher.TeacherID
  9  GROUP BY
 10      Teacher.TeacherID, Teacher.FirstName, Teacher.LastName
 11  HAVING
 12      COUNT(DISTINCT StudentModuleTeacher.ModuleID) > 1;
    Teacher.TeacherID, Teacher.FirstName, Teacher.LastName
                                          *
ERROR at line 10:
ORA-00904: "TEACHER"."LASTNAME": invalid identifier 


SQL> SELECT
  2      Teacher.FirstName,
  3      Teacher.LastName,
  4      COUNT(DISTINCT StudentModuleTeacher.ModuleID) AS TotalModules
  5  FROM
  6      Teacher
  7  JOIN
  8      StudentModuleTeacher ON Teacher.TeacherID = StudentModuleTeacher.TeacherID
  9  GROUP BY
 10      Teacher.FirstName, Teacher.LastName, Teacher.TeacherID
 11  HAVING
 12      COUNT(DISTINCT StudentModuleTeacher.ModuleID) > 1;
    Teacher.FirstName, Teacher.LastName, Teacher.TeacherID
                       *
ERROR at line 10:
ORA-00904: "TEACHER"."LASTNAME": invalid identifier 


SQL> DESC Teacher;
 Name                                                                                                                                                                                                                                                                                                  Null?    Type
 ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- -------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 TEACHERID                                                                                                                                                                                                                                                                                             NOT NULL NUMBER(38)
 TEACHERFIRSTNAME                                                                                                                                                                                                                                                                                      NOT NULL VARCHAR2(25)
 TEACHERLASTNAME                                                                                                                                                                                                                                                                                       NOT NULL VARCHAR2(25)
 TEACHEREMAIL                                                                                                                                                                                                                                                                                          NOT NULL VARCHAR2(30)
 DEPARTMENT                                                                                                                                                                                                                                                                                            NOT NULL VARCHAR2(25)
 PHONENUMBER                                                                                                                                                                                                                                                                                           NOT NULL VARCHAR2(10)

SQL> SELECT
  2      Teacher.FirstName,
  3      Teacher.LastName,
  4      COUNT(DISTINCT StudentModuleTeacher.ModuleID) AS TotalModules
  5  FROM
  6      Teacher
  7  JOIN
  8      StudentModuleTeacher ON Teacher.TeacherID= StudentModuleTeacher.TeacherID
  9  GROUP BY
 10      Teacher.TeacherID, Teacher.TeacherFirstName, Teacher.TeacherLastName
 11  HAVING
 12      COUNT(DISTINCT StudentModuleTeacher.ModuleID) > 1;
    Teacher.LastName,
    *
ERROR at line 3:
ORA-00904: "TEACHER"."LASTNAME": invalid identifier 


SQL> SELECT
  2      Teacher.TeacherFirstName,
  3      Teacher.TeacherLastName,
  4      COUNT(DISTINCT StudentModuleTeacher.ModuleID) AS TotalModules
  5  FROM
  6      Teacher
  7  JOIN
  8      StudentModuleTeacher ON Teacher.TeacherID= StudentModuleTeacher.TeacherID
  9  GROUP BY
 10      Teacher.TeacherID, Teacher.TeacherFirstName, Teacher.TeacherLastName
 11  HAVING
 12      COUNT(DISTINCT StudentModuleTeacher.ModuleID) > 1;

TEACHERFIRSTNAME          TEACHERLASTNAME           TOTALMODULES                                                                                                                                                                                                                                                                                                                                                                                                                                                    
------------------------- ------------------------- ------------                                                                                                                                                                                                                                                                                                                                                                                                                                                    
Sita                      Sharma                               2                                                                                                                                                                                                                                                                                                                                                                                                                                                    

SQL> SELECT
  2      Module.ModuleName,
  3      Assessment.AssessmentTitle,
  4      Assessment.AssessmentDeadline
  5  FROM
  6      Assessment
  7  JOIN
  8      Module ON Assessment.ModuleID = Module.ModuleID
  9  ORDER BY
 10      Assessment.AssessmentDeadline DESC
 11  FETCH FIRST 1 ROWS ONLY;
FETCH FIRST 1 ROWS ONLY
*
ERROR at line 11:
ORA-00933: SQL command not properly ended 


SQL> SELECT
  2      Module.ModuleName,
  3      Assessment.AssessmentTitle,
  4      Assessment.AssessmentDeadline
  5  FROM
  6      Assessment
  7  JOIN
  8      Module ON Assessment.ModuleID = Module.ModuleID
  9  ORDER BY
 10      Assessment.AssessmentDeadline DESC
 11  FETCH FIRST 1 ROWS ONLY;
FETCH FIRST 1 ROWS ONLY
*
ERROR at line 11:
ORA-00933: SQL command not properly ended 


SQL> SELECT
  2      Module.ModuleName,
  3      Assessment.AssessmentTitle,
  4      Assessment.AssessmentDeadline
  5  FROM
  6      Assessment
  7  JOIN
  8      Module ON Assessment.ModuleID = Module.ModuleID
  9  ORDER BY
 10      Assessment.AssessmentDeadline DESC
 11  WHERE ROWNUM = 1;
WHERE ROWNUM = 1
*
ERROR at line 11:
ORA-00933: SQL command not properly ended 


SQL> SELECT     ModuleName,     AssessmentTitle,     AssessmentDeadlineFROM (    SELECT         Module.ModuleName,         Assessment.AssessmentTitle,         Assessment.AssessmentDeadline    FROM         Assessment    JOIN         Module ON Assessment.ModuleID = Module.ModuleID    ORDER BY         Assessment.AssessmentDeadline DESC)WHERE ROWNUM = 1;
SELECT     ModuleName,     AssessmentTitle,     AssessmentDeadlineFROM (    SELECT         Module.ModuleName,         Assessment.AssessmentTitle,         Assessment.AssessmentDeadline    FROM         Assessment    JOIN         Module ON Assessment.ModuleID = Module.ModuleID    ORDER BY         Assessment.AssessmentDeadline DESC)WHERE ROWNUM = 1
                                                                            *
ERROR at line 1:
ORA-00936: missing expression 


SQL> SELECT
  2      ModuleName,
  3      AssessmentTitle,
  4      AssessmentDeadline
  5  FROM (
  6      SELECT
  7          Module.ModuleName,
  8          Assessment.AssessmentTitle,
  9          Assessment.AssessmentDeadline
 10      FROM
 11          Assessment
 12      JOIN
 13          Module ON Assessment.ModuleID = Module.ModuleID
 14      ORDER BY
 15          Assessment.AssessmentDeadline DESC
 16  )
 17  WHERE ROWNUM = 1;

MODULENAME                ASSESSMENTTITLE           ASSESSMEN                                                                                                                                                                                                                                                                                                                                                                                                                                                       
------------------------- ------------------------- ---------                                                                                                                                                                                                                                                                                                                                                                                                                                                       
Data Structures           Final Exam                15-AUG-24                                                                                                                                                                                                                                                                                                                                                                                                                                                       

SQL> SELECT
  2      Module.ModuleName,
  3      Assessment.AssessmentTitle,
  4      Assessment.AssessmentDeadline
  5  FROM (
  6      Assessment
  7  JOIN
  8      Module ON Assessment.ModuleID = Module.ModuleID
  9  ORDER BY
 10      Assessment.AssessmentDeadline DESC)
 11  FETCH FIRST 1 ROWS ONLY;
ORDER BY
*
ERROR at line 9:
ORA-00907: missing right parenthesis 


SQL> SELECT
  2      Student.FirstName,
  3      Student.LastName,
  4      SUM(Result.TotalMarks) AS TotalScore
  5  FROM
  6      Result
  7  JOIN
  8      Student ON Result.StudentID = Student.StudentID
  9  GROUP BY
 10      Student.StudentID, Student.FirstName, Student.LastName
 11  ORDER BY
 12      TotalScore DESC
 13  FETCH FIRST 3 ROWS ONLY;
FETCH FIRST 3 ROWS ONLY
*
ERROR at line 13:
ORA-00933: SQL command not properly ended 


SQL> SELECT
  2      FirstName,
  3      LastName,
  4      TotalScore
  5  FROM (
  6      SELECT
  7          Student.FirstName,
  8          Student.LastName,
  9          SUM(Result.TotalMarks) AS TotalScore
 10      FROM
 11          Result
 12      JOIN
 13          Student ON Result.StudentID = Student.StudentID
 14      GROUP BY
 15          Student.StudentID, Student.FirstName, Student.LastName
 16      ORDER BY
 17          TotalScore DESC
 18  )
 19  WHERE ROWNUM <= 3;

FIRSTNAME                 LASTNAME                  TOTALSCORE                                                                                                                                                                                                                                                                                                                                                                                                                                                      
------------------------- ------------------------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                                      
Hari                      Poudel                            95                                                                                                                                                                                                                                                                                                                                                                                                                                                      
Maya                      Sharma                            92                                                                                                                                                                                                                                                                                                                                                                                                                                                      
Ravi                      Bhandari                          90                                                                                                                                                                                                                                                                                                                                                                                                                                                      

SQL> SELECT
  2      Program.ProgramName,
  3      COUNT(Assessment.AssessmentID) AS TotalAssessments,
  4      AVG(Result.TotalMarks) AS AverageScore
  5  FROM
  6      Program
  7  JOIN
  8      Module ON Program.ProgramID = Module.ProgramID
  9  JOIN
 10      Assessment ON Module.ModuleID = Assessment.ModuleID
 11  JOIN
 12      Result ON Assessment.AssessmentID = Result.AssessmentID
 13  GROUP BY
 14      Program.ProgramName;

PROGRAMNAME               TOTALASSESSMENTS AVERAGESCORE                                                                                                                                                                                                                                                                                                                                                                                                                                                             
------------------------- ---------------- ------------                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Mathematics                              2         87.5                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Computer Science                         2         77.5                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Business Management                      2         92.5                                                                                                                                                                                                                                                                                                                                                                                                                                                             
Engineering                              1           92                                                                                                                                                                                                                                                                                                                                                                                                                                                             

SQL> SELECT
  2      Student.FirstName,
  3      Student.LastName,
  4      Result.TotalMarks
  5  FROM
  6      Student
  7  JOIN
  8      Result ON Student.StudentID = Result.StudentID
  9  JOIN
 10      Assessment ON Result.AssessmentID = Assessment.AssessmentID
 11  JOIN
 12      Module ON Assessment.ModuleID = Module.ModuleID
 13  WHERE
 14      Module.ModuleName = 'Databases'
 15      AND Result.TotalMarks > (
 16          SELECT
 17              AVG(Result.TotalMarks)
 18          FROM
 19              Result
 20          JOIN
 21              Assessment ON Result.AssessmentID = Assessment.AssessmentID
 22          JOIN
 23              Module ON Assessment.ModuleID = Module.ModuleID
 24          WHERE
 25              Module.ModuleName = 'Databases');

no rows selected

SQL> SELECT
  2      Student.FirstName,
  3      Student.LastName,
  4      Module.ModuleName,
  5      Result.TotalMarks,
  6      CASE
  7          WHEN Result.TotalMarks >= 40 THEN 'Pass'
  8          ELSE 'Fail'
  9      END AS Remarks
 10  FROM
 11      Student
 12  JOIN
 13      Result ON Student.StudentID = Result.StudentID
 14  JOIN
 15      Assessment ON Result.AssessmentID = Assessment.AssessmentID
 16  JOIN
 17      Module ON Assessment.ModuleID = Module.ModuleID;

FIRSTNAME                 LASTNAME                  MODULENAME                TOTALMARKS REMA                                                                                                                                                                                                                                                                                                                                                                                                                       
------------------------- ------------------------- ------------------------- ---------- ----                                                                                                                                                                                                                                                                                                                                                                                                                       
Hari                      Poudel                    Business Management               95 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Nisha                     Gautam                    Discrete Mathematics              88 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Amit                      Shrestha                  Programming Fundamentals          85 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Sita                      Thapa                     Data Structures                   70 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Ravi                      Bhandari                  Project Management                90 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Maya                      Sharma                    Database                          92 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       
Puja                      KC                        Advanced Programming              87 Pass                                                                                                                                                                                                                                                                                                                                                                                                                       

7 rows selected.

SQL>  SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS Date,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Specific Module Name'
 14  ORDER BY
 15      Announcement.AnnouncementDate ASC;
    Announcement.AnnouncementDate AS Date,
                                     *
ERROR at line 4:
ORA-00923: FROM keyword not found where expected 


SQL> SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS ADate,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Specific Module Name'
 14  ORDER BY
 15      Announcement.AnnouncementDate;

no rows selected

SQL> SELECT * FROM Announcement;

ANNOUNCEMENTID ANNOUNCEMENTTITLE         CONTENT                                            ANNOUNCEM   MODULEID                                                                                                                                                                                                                                                                                                                                                                                                    
-------------- ------------------------- -------------------------------------------------- --------- ----------                                                                                                                                                                                                                                                                                                                                                                                                    
           501 Class Schedule            The class will be held every Monday.               10-JAN-24        401                                                                                                                                                                                                                                                                                                                                                                                                    
           502 Project Deadline          Project submission due on 25th March.              01-FEB-24        402                                                                                                                                                                                                                                                                                                                                                                                                    
           503 Assignment 1              Assignment 1 is due next week.                     15-FEB-24        403                                                                                                                                                                                                                                                                                                                                                                                                    
           504 Exam Schedule             Final exam schedule released.                      01-MAR-24        404                                                                                                                                                                                                                                                                                                                                                                                                    
           505 Important Update          Assignment guidelines updated.                     01-APR-24        405                                                                                                                                                                                                                                                                                                                                                                                                    
           506 Semester Break            Semester break starts from next week.              01-MAY-24        406                                                                                                                                                                                                                                                                                                                                                                                                    
           507 Guest Lecture             A guest lecture on advanced programming.           01-JUN-24        407                                                                                                                                                                                                                                                                                                                                                                                                    

7 rows selected.

SQL> SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS Date,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Databases'
 14  ORDER BY
 15      Announcement.AnnouncementDate ASC;
    Announcement.AnnouncementDate AS Date,
                                     *
ERROR at line 4:
ORA-00923: FROM keyword not found where expected 


SQL> SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS ADate,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-05-01', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Databases'
 14  ORDER BY
 15      Announcement.AnnouncementDate ASC;

no rows selected

SQL> SELECT * FROM Module;

  MODULEID MODULENAME                   CREDITS TITLE                      PROGRAMID                                                                                                                                                                                                                                                                                                                                                                                                                                
---------- ------------------------- ---------- ------------------------- ----------                                                                                                                                                                                                                                                                                                                                                                                                                                
       403 Business Management                3 Basic Business Management        102                                                                                                                                                                                                                                                                                                                                                                                                                                
       404 Discrete Mathematics               4 Mathematics for Computing        103                                                                                                                                                                                                                                                                                                                                                                                                                                
       401 Programming Fundamentals           4 Introduction to Program          101                                                                                                                                                                                                                                                                                                                                                                                                                                
       402 Data Structures                    4 Introduction to Data             101                                                                                                                                                                                                                                                                                                                                                                                                                                
       405 Project Management                 3 Managing Projects                102                                                                                                                                                                                                                                                                                                                                                                                                                                
       406 Database                           4 Database Design                  104                                                                                                                                                                                                                                                                                                                                                                                                                                
       407 Advanced Programming               4 Advanced Programming             103                                                                                                                                                                                                                                                                                                                                                                                                                                

7 rows selected.

SQL> SELECT
  2      Announcement.AnnouncementTitle AS Title,
  3      Announcement.Content AS Details,
  4      Announcement.AnnouncementDate AS ADate,
  5      Module.ModuleName AS ModuleName
  6  FROM
  7      Announcement
  8  JOIN
  9      Module ON Announcement.ModuleID = Module.ModuleID
 10  WHERE
 11      Announcement.AnnouncementDate BETWEEN TO_DATE('2024-04-30', 'YYYY-MM-DD')
 12                                        AND TO_DATE('2024-05-28', 'YYYY-MM-DD')
 13      AND Module.ModuleName = 'Databases'
 14  ORDER BY
 15      Announcement.AnnouncementDate ASC;

no rows selected

SQL> SELECT
  2      ma.AnnouncementID,
  3      ma.ModuleID,
  4      ma.TeacherID,
