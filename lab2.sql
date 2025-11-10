create database UniDB;
Use  UniDB;
create table department(DeptID int primary key, DeptName varchar(15));
create table student (USN varchar(20) primary key,SName varchar(50) not null, DeptID int, DOB date,foreign key(DeptID) references Department(DeptID));
show databases;
desc Department;
 desc student;
create table coursereg(USN varchar(20),courseid varchar(10),primary key (USN, courseid));
Alter table coursereg
 add column semester INT;
 alter table coursereg
add constraint foreign key(USN) references Student(USN);
alter table coursereg add constraint foreign key(courseid) references Course(courseid);
alter table coursereg
 add constraint foreign key(courseid) references Course(courseid);
Create table marks (
USN varchar(20),
CourseID varchar(10),
score INT,
foreign key (USN) references Student(USN),
 foreign key (courseid) references course(courseid));
create table Course ( CourseID varchar(10) Primary key,CourseName varchar(20) not null,Credits int,deptId int,foreign key(DeptID) references Department(DeptID));
INSERT INTO Department VALUES (1,'Phy'),(2,'CS');
INSERT INTO Student VALUES
('24BSC101','Ravi Kumar',1,'2002-05-12'),
('24BSC102','Anita Sharma',2,'2001-11-23');
INSERT INTO Course VALUES('CS201','Quantum Mechanics',4,1),('CS202','Database Systems',3,2);
INSERT INTO CourseReg VALUES('24BSC01','CS201'),
('24BSC02','CS202');
desc CourseReg;
insert into marks values('24BSC101','CS201',87);
insert into marks values('24BSC131','CS201',87);
select * from student;
select * from course;
select * from coursereg;
select * from department;
select * from marks;