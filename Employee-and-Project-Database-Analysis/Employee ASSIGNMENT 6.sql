CREATE DATABASE EMPLOYEEDETAILS
USE EMPLOYEEDETAILS

CREATE TABLE EMPLOYEE_DETAILS
(EMPLOYYE_ID INT,
FIRSTS_NAME VARCHAR(40),
LAST_NAME VARCHAR(30),
SALARY INT,
JOINING_DATE DATETIME,
DEPARTMENT VARCHAR(30),
GENDER VARCHAR(10));

INSERT INTO EMPLOYEE_DETAILS VALUES
(1,'VIKAS','AHLAWAT',600000,'02-12-2013 11:16','IT','MALE'),
(2,'NIKITA','JAIN',530000,'02-14-2013 11:16','HR','FEMALE'),
(3,'ASHISH','KUMAR',1000000,'02-14-2013 11:16','IT','MALE'),
(4,'NIKHIL','SHARMA',480000,'02-15-2013 11:16','HR','MALE'),
(5,'ANISH','KADIAN',500000,'02-16-2013 11:16','PAROLL','MALE');


---1) Write a query to get all employee detail from "EmployeeDetail" table

SELECT * FROM EMPLOYEE_DETAILS

--2) Write a query to get only "FirstName" column from "EmployeeDetail" table

SELECT FIRSTS_NAME FROM EMPLOYEE_DETAILS

--3) Write a query to get FirstName in upper case as "First Name".

SELECT UPPER(FIRSTS_NAME) AS 'First Name' FROM EMPLOYEE_DETAILS

--4)Write a query to get FirstName in lower case as "First Name".

SELECT LOWER(FIRSTS_NAME) AS 'First Name' FROM EMPLOYEE_DETAILS

--5) Write a query for combine FirstName and LastName and display it as "Name" (also include white space between first name & last name)

SELECT CONCAT(FIRSTS_NAME,' ' ,LAST_NAME) AS 'NAME' FROM EMPLOYEE_DETAILS

--6) Select employee detail whose name is "Vikas"

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME='VIKAS'

---7) Get all employee detail from EmployeeDetail table whose "FirstName" start with latter 'a'.

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE'A%'

--8) Get all employee detail from EmployeeDetail table whose "FirstName" ENDS with latter 'a'.

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE'%A'

--9. Get all employee details from EmployeeDetail table whose "FirstName" end with 'h'

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE '%H'

--10. Get all employee detail from EmployeeDetail table whose "FirstName" start with any single character between 'a-p'

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE  '[A-P]%'

--11) Get all employee detail from EmployeeDetail table whose "FirstName" not start with any single character between 'a-p'

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME NOT LIKE'[A-P]%'

--12) Get all employee detail from EmployeeDetail table whose "Gender" end with 'le' and contain 4 letters. The Underscore(_) Wildcard Character represents any single character

SELECT * FROM EMPLOYEE_DETAILS
WHERE GENDER LIKE '__LE'

--13) Get all employee detail from EmployeeDetail table whose "FirstName" start with 'A' and contain 5 letters

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE 'A____'

--14) Get all employee detail from EmployeeDetail table whose "FirstName" containing '%'. ex:-"Vik%as".

SELECT *FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME LIKE '%[%]%';

--15) Get all unique "Department" from EmployeeDetail table

SELECT DISTINCT(DEPARTMENT) FROM EMPLOYEE_DETAILS

--16) Get the highest "Salary" from EmployeeDetail table.

SELECT MAX(SALARY) AS SALARY FROM EMPLOYEE_DETAILS

--17) Get the lowest "Salary" from EmployeeDetail table

SELECT MIN(SALARY) AS SALARY FROM EMPLOYEE_DETAILS

--18) Show "JoiningDate" in "dd mmm yyyy" format, ex- "15 Feb 2013

SELECT FORMAT(JOINING_DATE, 'dd MMM yyyy') AS JOININGDATE
FROM EMPLOYEE_DETAILS;

--19) Show "JoiningDate" in "yyyy/mm/dd" format, ex- "2013/02/15"

SELECT FORMAT(JOINING_DATE, 'yyyy MMM dd') as joiningdate
FROM EMPLOYEE_DETAILS

--20) Show only time part of the "JoiningDate"

SELECT FORMAT(JOINING_DATE, 'HH:MM ' ) AS TIME
FROM EMPLOYEE_DETAILS

--21) Get only Year part of "JoiningDate"

SELECT YEAR(JOINING_DATE) AS YEAR FROM EMPLOYEE_DETAILS

--22) Get only Month part of "JoiningDate”

SELECT MONTH(JOINING_DATE) AS MONTH FROM EMPLOYEE_DETAILS

--23) Get system date

SELECT GETDATE() AS SystemDate;

--24) Get UTC date.

SELECT GETUTCDATE() AS UTCDate;

--a) Get the first name, current date, joiningdate and diff between current date and joining date in months.

SELECT FIRSTS_NAME ,GETDATE() AS CURRENTDATE ,JOINING_DATE ,
DATEDIFF(MONTH,JOINING_DATE,GETDATE()) AS DATEDIFFS
FROM EMPLOYEE_DETAILS

--25) Get the first name, current date, joiningdate and diff between current date and joining date in days.

SELECT FIRSTS_NAME,GETDATE(),JOINING_DATE,
DATEDIFF(DAY,JOINING_DATE,GETDATE()) AS DATEDIFF
FROM EMPLOYEE_DETAILS

--26) Get all employee details from EmployeeDetail table whose joining year is 2013

SELECT * FROM EMPLOYEE_DETAILS
WHERE YEAR(JOINING_DATE)=2013

--27) Get all employee details from EmployeeDetail table whose joining month is Jan(1)

SELECT * FROM EMPLOYEE_DETAILS
WHERE MONTH(JOINING_DATE)=1

--28) Get all employee details from EmployeeDetail table whose joining month is Jan(1)

SELECT * FROM EMPLOYEE_DETAILS
WHERE MONTH(JOINING_DATE)=2

--29) Get how many employee exist in "EmployeeDetail" table

SELECT COUNT(*) AS TOTAL FROM EMPLOYEE_DETAILS

--31. Select only one/top 1 record from "EmployeeDetail" table

SELECT TOP(1)* FROM EMPLOYEE_DETAILS

--32. Select all employee detail with First name "Vikas","Ashish", and "Nikhil".

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME IN ('VIKAS','ASHISH','NIKHIL')

--33. Select all employee detail with First name not in "Vikas","Ashish", and "Nikhil"

SELECT * FROM EMPLOYEE_DETAILS
WHERE FIRSTS_NAME NOT IN ('VIKAS','ASHISH','NIKHIL')

--34. Select first name from "EmployeeDetail" table after removing white spaces from right side

SELECT RTRIM(FIRSTS_NAME) AS FirstName
FROM EMPLOYEE_DETAILS;

--35. Select first name from "EmployeeDetail" table after removing white spaces from left side

SELECT LTRIM(FIRSTS_NAME) AS FIRSTNAME FROM EMPLOYEE_DETAILS

--36. Display first name and Gender as M/F.(if male then M, if Female then F)

SELECT FIRSTS_NAME ,
CASE
	WHEN GENDER = 'MALE' THEN 'M' 
	WHEN GENDER = 'FEMALE' THEN 'F'
END GENDER 
FROM EMPLOYEE_DETAILS

--37. Select first name from "EmployeeDetail" table prifixed with "Hello

SELECT 'HELLO ' +FIRSTS_NAME FROM EMPLOYEE_DETAILS

--38. Get employee details from "EmployeeDetail" table whose Salary greater than 600000

SELECT * FROM EMPLOYEE_DETAILS
WHERE SALARY>600000

--39. Get employee details from "EmployeeDetail" table whose Salary less than 700000

SELECT * FROM EMPLOYEE_DETAILS
WHERE SALARY<700000

--40. Get employee details from "EmployeeDetail" table whose Salary between 500000 than 600000

SELECT * FROM EMPLOYEE_DETAILS
WHERE SALARY BETWEEN 500000 AND  600000

--41. Give records of ProjectDetail table

CREATE TABLE PROJECT_TABLE
(PROJECTDETAILID INT ,
EMPLOYEEDETAILID INT,
PROJECTNAME VARCHAR(20));

INSERT INTO PROJECT_TABLE VALUES
(1,1,'TASK TRACK'),
(2,2,'CLP'),
(3,3,'SUREVY MANAGMENT'),
(4,4,'HR MANAGMENT'),
(5,5,'TASK TRACK'),
(6,6,'GRS'),
(7,7,'DDS'),
(8,8,'HR MANAGMENT'),
(9,9,'GL MANAGMENT');

--42. Write the query to get the department and department wise total(sum) salary from "EmployeeDetail" table.

SELECT DEPARTMENT,SUM(SALARY) AS TOTAL_SALARY FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT

--43. Write the query to get the department and department wise total(sum) salary, display it in ascending order according to salary.

SELECT DEPARTMENT,SUM(SALARY)AS TOTAL_SALARY FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT
ORDER BY TOTAL_SALARY ASC

--44. Write the query to get the department and department wise total(sum) salary, display it in descending order according to salary

SELECT DEPARTMENT ,SUM(SALARY) AS TOTAL_SALARY FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT
ORDER BY TOTAL_SALARY DESC

--45. Write the query to get the department, total no. of departments, total(sum) salary with respect to department from "EmployeeDetail" table.

SELECT DEPARTMENT ,COUNT(DEPARTMENT) AS COUNT,SUM(SALARY) AS TOTAL FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT

--46. Get department wise average salary from "EmployeeDetail" table order by salary ascending

SELECT DEPARTMENT , AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT
ORDER  BY AVG_SALARY ASC

--47 . Get department wise maximum salary from "EmployeeDetail" table order by salary ascending

SELECT DEPARTMENT,MAX(SALARY) AS MAXSALARY FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT
ORDER BY MAXSALARY ASC

--48.Get department wise minimum salary from "EmployeeDetail" table order by salary ascending.

SELECT DEPARTMENT,MIN(SALARY) AS MINSALARY FROM EMPLOYEE_DETAILS
GROUP BY DEPARTMENT
ORDER BY MINSALARY ASC

--50. Join both the table that is Employee and ProjectDetail based on some common paramter

SELECT * FROM EMPLOYEE_DETAILS
JOIN 
PROJECT_TABLE
ON
EMPLOYEE_DETAILS.EMPLOYYE_ID=PROJECT_TABLE.EMPLOYEEDETAILID

--51. Get employee name, project name order by firstname from "EmployeeDetail" and "ProjectDetail" for those employee which have assigned project already.'

SELECT FIRSTS_NAME,PROJECTNAME FROM EMPLOYEE_DETAILS
INNER JOIN 
PROJECT_TABLE
ON
EMPLOYEE_DETAILS.EMPLOYYE_ID=PROJECT_TABLE.EMPLOYEEDETAILID
ORDER BY FIRSTS_NAME  ASC

--52. Get employee name, project name order by firstname from "EmployeeDetail" and "ProjectDetail" for all employee even they have not assigned project.

SELECT FIRSTS_NAME,PROJECTNAME FROM EMPLOYEE_DETAILS
INNER JOIN 
PROJECT_TABLE
ON
EMPLOYEE_DETAILS.EMPLOYYE_ID=PROJECT_TABLE.EMPLOYEEDETAILID
ORDER BY FIRSTS_NAME  ASC

--53) Get employee name, project name order by firstname from "EmployeeDetail" and "ProjectDetail" for all employee if project is not assigned then display "-No Project Assigned"

SELECT 
    E.FIRSTS_NAME,
    COALESCE(P.PROJECTNAME, '-No Project Assigned') AS PROJECTNAME
FROM EMPLOYEE_DETAILS E
LEFT JOIN PROJECT_TABLE P
    ON E.EMPLOYYE_ID = P.EMPLOYEEDETAILID
ORDER BY E.FIRSTS_NAME ASC;

--54.Get all project name even they have not matching any employeeid, in left table, order by firstname from "EmployeeDetail" and "ProjectDetail

SELECT 
    E.FIRSTS_NAME,
    P.PROJECTNAME
FROM PROJECT_TABLE P
LEFT JOIN EMPLOYEE_DETAILS E
    ON P.EMPLOYEEDETAILID = E.EMPLOYYE_ID
ORDER BY E.FIRSTS_NAME ASC;

SELECT* FROM EMPLOYEE_DETAILS
SELECT * FROM PROJECT_TABLE

--55. Get complete record (employeename, project name) from both tables ([EmployeeDetail],[ProjectDetail]), if no match found in any table then show NULL

SELECT * FROM EMPLOYEE_DETAILS
RIGHT JOIN 
PROJECT_TABLE
ON 
EMPLOYEE_DETAILS.EMPLOYYE_ID=PROJECT_TABLE.EMPLOYEEDETAILID

--58.Write down the query to fetch EmployeeName & Project who has assign more than one project


SELECT E.FIRSTS_NAME, P.ProjectName
FROM EMPLOYEE_DETAILS E
INNER JOIN PROJECT_TABLE P
    ON E.EMPLOYYE_ID = P.PROJECTDETAILID
WHERE E.EMPLOYYE_ID IN
(
    SELECT EMPLOYEEDETAILID
    FROM PROJECT_TABLE
    GROUP BY EMPLOYEEDETAILID
    HAVING COUNT(PROJECTDETAILID) > 1
)
ORDER BY E.FIRSTS_NAME;

--59. Write down the query to fetch ProjectName on which more than one employee are working along with EmployeeName

SELECT P.ProjectName, E.FIRSTS_NAME
FROM PROJECT_TABLE P
INNER JOIN EMPLOYEE_DETAILS E
ON 
P.EMPLOYEEDETAILID = E.EMPLOYYE_ID
WHERE P.ProjectName IN
(
    SELECT ProjectName
    FROM PROJECT_TABLE
    GROUP BY ProjectName
    HAVING COUNT(DISTINCT EMPLOYEEDETAILID) > 1
)
ORDER BY P.ProjectName, E.FIRSTS_NAME;



--60. Apply Cross Join in Both the tables

SELECT * FROM EMPLOYEE_DETAILS
CROSS JOIN 
PROJECT_TABLE
