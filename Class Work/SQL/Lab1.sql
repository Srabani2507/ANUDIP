use work;

create table Student(StudentID int primary key, FirstName varchar(30), 
LastName varchar(30), DateOfBirth date, Gender varchar(10), Email varchar(30), Phone varchar(30));

desc student;

create table Course (CourseID int primary key, CourseTitle varchar(20), Credits int);
desc course;

create table Instructor (InstructorID int primary key, FirstName varchar(20), LastName varchar(20), Email varchar(30));
desc instructor;

Create table Enrollment (EnrollmentID int primary key, EnrollmentDate date, StudentID int, 
							foreign key(StudentID) references Student(StudentID), 
                            CourseID int, foreign key(CourseID) references Course(CourseID), InstructorID int, 
                            foreign key(InstructorID) references Instructor(InstructorID));
desc enrollment;

create table Score (ScoreID int primary key, CourseID int, foreign key(CourseID) references Course(CourseID), StudentID int, foreign key(StudentID) references Student(StudentID), DateOfExam date, CreditObtained int);
desc Score;

create table Feedback (FeedbackID int primary key, StudentID int, foreign key(StudentID) references Student(StudentID), FeedbackDate date, Feedback varchar(50));
desc Feedback; 
