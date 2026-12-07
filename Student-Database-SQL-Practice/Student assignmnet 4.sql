CREATE DATABASE COLLEGE
 USE COLLEGE

QUE1:-Create a Student table and ADD 20 records in them
ANS==>
CREATE TABLE STUDENT
 (STUDENTID INT ,
 NAMES VARCHAR(30),
 SURNAME VARCHAR (30),
 DOB DATE,
 GENDER CHAR(20),
 CLASS VARCHAR(40),
 POINTS INT )

 SELECT * FROM STUDENT

 INSERT INTO STUDENT VALUES
 (101,'RUCHI','SURYAVASHI','2001-02-09','FEMALE','10A',89),
 (102,'RAJ','YADAV','2003-03-03','MALE','10B',90),
 (103,'MAYA','SATPUTE','2007-11-15','FEMALE','11A',67),
 (104,'ELLY','BROWN','2009-05-09','FEMALE','11C',76),
 (105,'PREM','VIDYA','2001-12-22','MALE','10D',35),
 (106,'RUDRA','SINGH','2005-07-31','MALE','11A',56),
 (107,'PIYUSH','RATHI','2001-07-29','MALE','11A',87),
 (108,'RANI','RAJ','2009-05-10','FEMALE','10B',98),
 (109,'PURVA','MATTE','2010-03-11','FEMALE','11B',90),
 (110,'SHARDA','KAPOOR','2007-09-29','FEMALE','11A',74),
 (111,'NAYAN','DEEWAN','2002-08-30','MALE','10A',76),
 (112,'ADITYA','MITAL','2003-05-06','MALE','10C',45),
 (113,'RAM','SURYAVANSHI','2007-05-06','MALE','11A',90),
 (114,'ALIYA','SINGH','2004-12-06','FEMALE','11B',74),
 (115,'VIVEK','NIGAM','2010-12-25','MALE','11B',76),
 (116,'RIYA','NAGRALE','2003-05-26','FEMALE','10C',88),
 (117,'JANVHI','WAGHMARE','2006-01-14','FEMALE','11C',77),
 (118,'GUNGUN','MALHAN','2008-02-17','FEMALE','10C',56),
 (119,'NAYRA','SINGH','2002-03-10','FEMALE','10A',67),
 (120,'VANI','KAPOOR','2009-05-06','FEMALE','10B',99)

Example 1:  List all the records in the student chart
 SELECT NAMES,SURNAME,CLASS FROM STUDENT

Example 2: List the name surname and class of the student in the student table
ANS==>

UPDATE STUDENT 
SET GENDER='F'
WHERE GENDER='FEMALE'

 SELECT * FROM STUDENT

SELECT DISTINCT class
FROM STUDENT

Example 3: List the gender Female (F) records in the student table
ANS==>
SELECT GENDER,NAMES FROM STUDENT 
WHERE GENDER='F' AND CLASS='10A'


Example 4 : List the names of each class in the way of being seen once in the student table
ANS==>
    select DISTINCT CLASS from [dbo].[STUDENT]
	
Example 5: List the students with Female gender and the class 10Math in the student table
ANS==>
         SELECT NAMES FROM STUDENT
         WHERE GENDER='F' AND CLASS ='10A'	
		 
Example 6: List the names, surnames and classes of the students in the class 10Math or 10Sci in the student table		 
ANS==>
       SELECT NAMES ,SURNAME,CLASS FROM STUDENT 
       WHERE CLASS='11A' OR CLASS='10B'
	   
Example 7: List the students name surname and school number in the student table
ANS==>
        SELECT NAMES ,SURNAME,POINTS FROM STUDENT 

Example 8: List the students name and surname by combining them as name surname in the student table
ANS==>
       		SELECT CONCAT (NAMES,' ' ,SURNAME)
            AS FULLNAME FROM STUDENT

Example 9: List the students with the names starting with “A” letter in the student table
ANS==>
         SELECT NAMES FROM STUDENT 
         WHERE NAMES LIKE('A%')
		 
Example 10: List the students with names start with E , S and R in the student table
ANS==> 
        SELECT NAMES FROM STUDENT 
        WHERE NAMES LIKE('E%') OR NAMES LIKE('S%') 
        OR NAMES LIKE('R%')