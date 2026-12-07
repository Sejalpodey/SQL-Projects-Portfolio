CREATE DATABASE order_stores_data
USE ORDER_STORES_DATA
------------------------------------------------------

CREATE TABLE ORDERS_TABLE 
(ORDER_DATE DATE,
REGION VARCHAR(35),
REP VARCHAR (40),
ORDER_ITEM VARCHAR(23),
UNITS INT,
UNIT_COST INT,
TOTAL_PRICE DECIMAL(10,2),
ORDER_ID INT NOT NULL)


CREATE TABLE STORES_TABLE
(STORE_ID INT PRIMARY KEY NOT NULL,
STORE_TYPE CHAR (10),
ASSORTMENT INT,
COMPETITIONDISTANCE INT ,
MONTHS INT ,
YEARS INT ,
PROMOINTERVAL VARCHAR(20))
---------------------------------------------------------------

INSERT INTO ORDERS_TABLE VALUES
('1-6-21','East','Aruna','Pencil',95,	 1.99, 189.05,1),
('1-23-21','Central','Kivell','Eraser',50	,19.99 , 999.50 ,2),
('2-9-21','Central','Ganesh',	'',36,4.99,179.64 ,3),
('2-26-21','Central','Payal','',	27,19.99 ,539.73 ,4),
('3-15-21','West','Sorvino','',56	,2.99 ,167.44 ,5),
('4-1-21','East','Hitesh','Pencil',60,4.99 , 299.40 ,6),
('4-18-21','Central','Akshita','',75,	 1.99 ,149.25,7),
('5-5-21','Central','Ruchika','Books',90,4.99 , 449.10,8),
('5-22-21','West','Surbhi', '',32,1.99 ,63.68 ,9),
('6-8-21','East','Jones','Suitcase',60,8.99 , 539.40 ,10)

INSERT INTO STORES_TABLE VALUES
(1,	'c',	37,	1270,   9, 2008	,'Jan'),
(2,	'a',	45,	570	,   11, 2007, 'Feb'),
(3,	'a',	46,	14130,	12,	2006, 'Mar'),
(4,	'c',	39,	620,	9,	2009,  ''),
(5,	'a',	38,	29910,	4,	2015,  'May'),
(6,	'a',	44,	310,	12,	2013, 'June'),
(7,	'a',	32,	24000,	4,	2013,	''),
(8,	'a',	41,	7520,	10,	2014,	'Aug'),
(9,	'a',	49,	2030,	8,	2000,	''),
(10,'a',	26,	3160,	9,	2009,	'Oct')

----------------------------------------------------------------------------
ALTER TABLE ORDERS_TABLE
ADD  PRIMARY KEY(ORDER_ID)
------------------------------------------------

ALTER TABLE  STORES_TABLE 
ADD STORE_NAMES VARCHAR(20)

SELECT * FROM STORES_TABLE
-----------------------------------------------------

UPDATE STORES_TABLE
SET STORE_NAMES = CASE STORE_ID
WHEN 1 THEN 'Car'
WHEN 2 THEN 'Bikes'
WHEN 3 THEN 'Hardware'
WHEN 4 THEN 'Electrics'
WHEN 5 THEN 'Fibers'
WHEN 6 THEN 'Elastics'
WHEN 7 THEN 'Books'
WHEN 8 THEN 'Shoes'
WHEN 9 THEN 'Clothes'
WHEN 10 THEN 'Scraps'
END
WHERE STORE_ID BETWEEN 1 AND  10

--------------------------------------------

ALTER TABLE STORES_TABLE
ADD FOREIGN KEY (STORE_ID) 
REFERENCES ORDERS_TABLE(ORDER_ID)
-----------------------------------------------

UPDATE ORDERS_TABLE
SET ORDER_ITEM = CASE ORDER_ID
WHEN 1 THEN 'Pencil'
WHEN 2 THEN  'Eraser'
WHEN 3 THEN 'Compass'
WHEN 4 THEN 'Torch'
WHEN 5 THEN 'Phone'
WHEN 6 THEN 'Pencil'
WHEN 7 THEN 'Laptop'
WHEN 8 THEN 'Books'
WHEN 9 THEN 'Box'
WHEN 10 THEN  'Suitcase'
END 
WHERE ORDER_ID BETWEEN 1 AND 10

SELECT * FROM ORDERS_TABLE
-------------------------------------------------------------------
SELECT * FROM STORES_TABLE

UPDATE STORES_TABLE
SET PROMOINTERVAL ='April'
WHERE STORE_ID = 4 

UPDATE STORES_TABLE
SET PROMOINTERVAL ='July'
WHERE STORE_ID = 7 

UPDATE STORES_TABLE
SET PROMOINTERVAL ='Sept'
WHERE STORE_ID = 9
-----------------------------------------------

EXEC sp_rename 'STORES_TABLE.ASSORTMENT', 'STORES_NOS'
--------------------------------------------------

SELECT * FROM STORES_TABLE
SELECT * FROM ORDERS_TABLE

EXEC sp_rename 'ORDERS_TABLE.ORDER_ITEM', 'ITEM_NAME'
EXEC sp_rename 'ORDERS_TABLE.REP', 'CUSTOMERS_NAME'
------------------------------------------------------------------

SELECT * FROM ORDERS_TABLE
ORDER BY UNIT_COST DESC , TOTAL_PRICE ASC

-------------------------------------------------------------

EXEC sp_rename 'ORDERS_TABLE.CUSTOMERS_NAME', 'CUS_NAME'
SELECT *FROM ORDERS_TABLE

SELECT REGION ,COUNT (CUS_NAME)
AS CUS_COUNT
FROM ORDERS_TABLE
GROUP BY REGION

------------------------------------

SELECT SUM(TOTAL_PRICE) AS TOTAL_PRICE ,SUM(UNIT_COST) AS TOTAL_COST FROM ORDERS_TABLE

--------------------------------------------------

SELECT ORDERS_TABLE.ORDER_DATE ,ORDERS_TABLE.UNIT_COST ,STORES_TABLE.STORE_TYPE,STORES_TABLE.YEARS
INTO ORDER_STORE_TABLE
FROM ORDERS_TABLE
JOIN
STORES_TABLE
ON 
ORDERS_TABLE.ORDER_ID=STORES_TABLE.STORE_ID

SELECT * FROM ORDER_STORE_TABLE
----------------------------------------------------------

SELECT ITEM_NAME,REGION FROM ORDERS_TABLE
WHERE ORDER_ID IN (4,5,6,9)
----------------------------------------------------

SELECT YEARS FROM STORES_TABLE
WHERE COMPETITIONDISTANCE IN (29910,310,3160)

--------------------------------------------------------------
SELECT ITEM_NAME FROM ORDERS_TABLE
WHERE TOTAL_PRICE>200 AND TOTAL_PRICE<400
-------------------------------------------

EXEC sp_rename 'STORES_TABLE.COMPETITIONDISTANCE','CD' 
SELECT SUM(CD) AS TOTAL_CD FROM STORES_TABLE
--------------------------------------------------------

SELECT COUNT(STORE_TYPE) AS COUNT_OF_ST,COUNT(CD) AS COUNT_OF_CD FROM STORES_TABLE
---------------------------------------------------

SELECT * FROM ORDERS_TABLE
CROSS JOIN
STORES_TABLE


DROP DATABASE order_stores_data