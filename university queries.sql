create database university;
use university;

-- QUESTION NUMBER 1 :-

create table STUDENT(
Student_ID int (7) primary key 	default 9025000,
Name char (20),
Login char (10),
Age int check(18<= age),
GPA float not null

);
/* desc student;
+------------+----------+------+-----+---------+-------+
| Field      | Type     | Null | Key | Default | Extra |
+------------+----------+------+-----+---------+-------+
| Student_ID | int      | NO   | PRI | 9025000 |       |
| Name       | char(20) | YES  |     | NULL    |       |
| Login      | char(10) | YES  |     | NULL    |       |
| Age        | int      | YES  |     | NULL    |       |
| GPA        | float    | NO   |     | NULL    |       |
+------------+----------+------+-----+---------+-------+
*/



create table COURSE(
Course_ID varchar(6) primary key,
Name char (20),
Credit int(1) check(credit <=4),
Lecturer_ID int(3) default 111
);
/* desc course;
+-------------+------------+------+-----+---------+-------+
| Field       | Type       | Null | Key | Default | Extra |
+-------------+------------+------+-----+---------+-------+
| Course_ID   | varchar(6) | NO   | PRI | NULL    |       |
| Name        | char(20)   | YES  |     | NULL    |       |
| Credit      | int        | YES  |     | NULL    |       |
| Lecturer_ID | int        | YES  |     | 111     |       |
+-------------+------------+------+-----+---------+-------+
*/



create table ENROLLED(
Student_ID int (7) ,
Course_ID varchar(6),
Grade char(1),
primary key(Student_ID,Course_ID),
foreign key (Student_ID) references student(Student_ID),
foreign key (Course_ID) references course(Course_ID)
);
/* desc enrolled;
+------------+------------+------+-----+---------+-------+
| Field      | Type       | Null | Key | Default | Extra |
+------------+------------+------+-----+---------+-------+
| Student_ID | int        | NO   | PRI | NULL    |       |
| Course_ID  | varchar(6) | NO   | PRI | NULL    |       |
| Grade      | char(1)    | YES  |     | NULL    |       |
+------------+------------+------+-----+---------+-------+
*/




/*
 show tables;
+----------------------+
| Tables_in_university |
+----------------------+
| COURSE               |
| ENROLLED             |
| STUDENT              |
+----------------------+
*/




INSERT INTO Student (Student_ID, Name, Login, Age, GPA) VALUES
(9025100, 'Malek', 'A@5100', 18, 2.8),
(9025101, 'Ahmad', 'B@5101', 19, 2.9),
(9025102, 'Muhammad', 'C@5102', NULL, 3.5),
(9025103, 'Khaled', 'D@5103', 22, 3.7),
(9025104, 'Sami', 'E@5104', NULL, 4.0),
(9025105, 'Yazan', 'F@5105', 19, 3.6);

/* SELECT * FROM student;
+------------+----------+--------+------+-----+
| Student_ID | Name     | Login  | Age  | GPA |
+------------+----------+--------+------+-----+
|    9025100 | Malek    | A@5100 |   18 | 2.8 |
|    9025101 | Ahmad    | B@5101 |   19 | 2.9 |
|    9025102 | Muhammad | C@5102 | NULL | 3.5 |
|    9025103 | Khaled   | D@5103 |   22 | 3.7 |
|    9025104 | Sami     | E@5104 | NULL |   4 |
|    9025105 | Yazan    | F@5105 |   19 | 3.6 |
+------------+----------+--------+------+-----+*/




INSERT INTO Course (Course_ID, Name, Credit, Lecturer_ID) VALUES
('CIS124', 'Compute Application', 1, 007),
('CIS142', 'Program using Python', 4, 002),
('CIS201', 'Information Systems', 3, 005),
('CIS208', 'Mobile Application', 4, 007),
('CIS242', 'System Design', 4, 003),
('CIS260', 'Database Management', 4, 002);
/*SELECT * FROM course;
+-----------+----------------------+--------+-------------+
| Course_ID | Name                 | Credit | Lecturer_ID |
+-----------+----------------------+--------+-------------+
| CIS124    | Compute Application  |      1 |           7 |
| CIS142    | Program using Python |      4 |           2 |
| CIS201    | Information Systems  |      3 |           5 |
| CIS208    | Mobile Application   |      4 |           7 |
| CIS242    | System Design        |      4 |           3 |
| CIS260    | Database Management  |      4 |           2 |
+-----------+----------------------+--------+-------------+
*/




INSERT INTO Enrolled (Student_ID, Course_ID, Grade) VALUES
(9025100, 'CIS124', 'A'),
(9025104, 'CIS208', 'C'),
(9025101, 'CIS142', 'B'),
(9025103, 'CIS201', 'A'),
(9025104, 'CIS242', 'B'),
(9025102, 'CIS260', 'D'),
(9025103, 'CIS260', 'F'),
(9025101, 'CIS260', 'D');
/*mysql> SELECT * FROM enrolled;
+------------+-----------+-------+
| Student_ID | Course_ID | Grade |
+------------+-----------+-------+
|    9025100 | CIS124    | A     |
|    9025101 | CIS142    | B     |
|    9025101 | CIS260    | D     |
|    9025102 | CIS260    | D     |
|    9025103 | CIS201    | A     |
|    9025103 | CIS260    | F     |
|    9025104 | CIS208    | C     |
|    9025104 | CIS242    | B     |
+------------+-----------+-------+
*/



-- QUESTION NUMBER 3 :-

ALTER TABLE Student
ADD COLUMN F_name CHAR(20)  DEFAULT 'name';
/*desc student;
+------------+----------+------+-----+---------+-------+
| Field      | Type     | Null | Key | Default | Extra |
+------------+----------+------+-----+---------+-------+
| Student_ID | int      | NO   | PRI | 9025000 |       |
| Name       | char(20) | YES  |     | NULL    |       |
| Login      | char(10) | YES  |     | NULL    |       |
| Age        | int      | YES  |     | NULL    |       |
| GPA        | float    | NO   |     | NULL    |       |
| F_name     | char(20) | YES  |     | name    |       |
+------------+----------+------+-----+---------+-------+
*/


