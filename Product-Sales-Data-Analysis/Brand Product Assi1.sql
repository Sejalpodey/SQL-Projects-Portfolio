BASIC QUESTION 

QUE 1=>Create two Databases Name :- Brands , and  Products
ANS=>
CREATE DATABASE BRAND
CREATE DATABASE PRODUCT
USE BRAND

QUE2=>2) Create two tables in SQL Server  name  as ITEMS_Table in Brands database and PRODUCT_Table in Products database.
ANS=>
CREATE TABLE ITEM_TABLE
(ITEM_ID INT ,
ITEM_DESCRIPTION VARCHAR (200),
VENDOR_NOS INT,
VENDOR_NAME CHAR (150),
BOTTLE_SIZE INT,
BOTTTLE_PRICE MONEY
)

USE PRODUCT

CREATE TABLE PRODUCT_TABLE
(PRODUCT_ID INT ,
COUNTRY VARCHAR(160),
PRODUCT VARCHAR(150),
UNITS_SOLD INT,
MANUFACTURING_PRICE DECIMAL(15,3),
SALES_PRICE DECIMAL(15,3),
Gross_Sales DECIMAL(15,3),
Sales DECIMAL(15,3),
COGS DECIMAL(15,3),
Profit MONEY,
DATES DATE,
MONTH_NUM INT,
MONTHS CHAR (222),
YEARS SMALLINT
)

QUE 3=>After Creating both the tables Add records in that tables (records are available above)
ANS=>
INSERT INTO [dbo].[ITEM_TABLE] VALUES
(1,'Travis Hasse Apple Pie',305,'Mhw Ltd',750, $9.77 ) ,
(2,'Daristi Xtabentun',391,'Anchor Distilling (preiss Imports)',750,$14.12 ),
(3,'Hiram Walker Peach Brandy',370,'Pernod Ricard Usa/austin Nichols',1000,$6.50) ,
(4,'Oak Cross Whisky',305,'Mhw Ltd',750,$25.33 ),
(5,'Uv Red(cherry) Vodka',380 , 'Phillips Beverage Company'	,200 ,$1.97 ),
(6,'Heaven Hill Old Style White Label',259,'Heaven Hill Distilleries Inc.',750,$6.37 ),
(7,'Hyde Herbal Liqueur',194,'Fire Tail Brands Llc',750,$5.06),
(8,'Dupont Calvados Fine Reserve',403,'Robert Kacher Selections',750,$23.61 )



INSERT INTO PRODUCT_TABLE VALUES
(1,'canada','carretera',1618.5,$3,$20,$32370,32370.00,16185.00,16185.00,'01-01-2024',1,'january',2014),
(2,'germany','carretera',1321.0,$3,$20,$26420,26420.00,13210.00,13210.00,'01-01-2024',1,'january',2015),
(3,'france','carretera',2178,$3,$15,$32670.00,32670.00,21780.00,10890.00,'01-06-2014',6,'june',2016),
(4,'Germany','Carretera',888,$3,$15,$13320.00,13320.00,8880,4440,'01-06-2014',6,'june',2017),
(5,'Mexico','Carretera',2470,$3,$15,$37050.00,37050.00,24700.00,12350.00,'01-06-2014',6,'june',2018),
(6,	'Germany','Carretera',1513,$3,$350,$529550.00,529550.00,393380.00,136170.00,'01-12-2014',12,'december',2019),
(7,'Germany','Montana', 921,$5,$15,$13815.00,13815.00,9210.00,4605.00,'01-03-2014',3,'marxch',2020),
(8,'Canada','Montana', 2518,$5,$12,$30216.00,30216.00,7554.00,22662.00,'01-06-2014',6,'june',2021)

select * from item_table
use product
select * from product_table


QUE 4=>Delete those product having the Units Sold 1618.5 , 888 and 2470

DELETE FROM PRODUCT_TABLE
WHERE UNITS_SOLD IN (1618.5 , 888, 2470)

QUE 5=> DROP the table and Create it again.

DROP TABLE PRODUCT_TABLE

---------------------------------------------------
--INTERMEDIATE QUE---
SELECT*FROM PRODUCT_TABLE

QUE 1=> Find the Total Sale Price  and  Gross Sales 
ANS=>
SELECT SUM(SALES_PRICE) AS TOTAL_SALES_PRICE,SUM(GROSS_SALES) 
AS TOTAL_GROSS_PRICE FROM PRODUCT_TABLE

QUE 2=> In which year we have got the highest sales
ANS=>
SELECT TOP 1 Years,SUM(Sales) AS Total_Sales
FROM Product_table
GROUP BY Years
ORDER BY Total_Sales DESC;

SELECT * FROM PRODUCT_TABLE

QUE 3=>Which Product having the sales of $ 37,050.00
ANS=>
SELECT PRODUCT  FROM PRODUCT_TABLE
WHERE SALES =37050.00

QUE 4=>Which Countries lies between profit of $ 4,605 to $  22 , 662.00
ANS=>
SELECT COUNTRY FROM PRODUCT_TABLE
WHERE PROFIT BETWEEN 4605.00 AND 22662.00

QUE 5=>Which Product Id having the sales of $ 24 , 700.00
ANS=>
SELECT PRODUCT_ID FROM PRODUCT_TABLE
WHERE SALES =24700.00

---------------------------
SELECT * FROM ITEM_TABLE
SELECT * FROM PRODUCT_TABLE

QUE 1=> Find the item_description having the bottle size of 750
ANS=>
SELECT ITEM_DESCRIPTION FROM ITEM_TABLE
WHERE BOTTLE_SIZE =750

QUE 2=> Find the vendor Name having the vendor_nos 305 , 380 , 391
ANS=>
SELECT VENDOR_NAME FROM ITEM_TABLE
WHERE VENDOR_NOS IN (305,380,391)

QUE 3=> What is total Bottle_price 
ANS=>
SELECT SUM (BOTTTLE_PRICE) 
AS TOTAL_SALES
FROM ITEM_TABLE

QUE 4=>Make Primary Key to Item_id
ANS=>
alter table ITEM_TABLE
alter column ITEM_id int not null;

ALTER TABLE ITEM_TABLE
ADD  PRIMARY KEY (ITEM_ID)

QUE 5=> Which item id having the bottle_price of $ 5.06
ANS=>
SELECT ITEM_ID FROM ITEM_TABLE 
WHERE BOTTTLE_PRICE = 5.06
----------------------------------------------------
ADVANCE QUES 

1) Apply INNER  , FULL OUTER , LEFT JOIN types on both the table 
2) Apply  OUTER  ,  RIGHT JOIN , CROSS JOIN types  on both the table 
3) Find the item_description and Product having the gross sales of 13,320.00
4) Split the Item_description Column into Columns Item_desc1 and Item_desc2

ANS 1=>
SELECT *
FROM BRAND.dbo.ITEM_TABLE
INNER JOIN
PRODUCT.dbo.PRODUCT_TABLE
ON 
ITEM_TABLE.ITEM_ID=PRODUCT_TABLE.PRODUCT_ID


SELECT *
FROM BRAND.dbo.ITEM_TABLE
FULL JOIN
PRODUCT.dbo.PRODUCT_TABLE
ON 
ITEM_TABLE.ITEM_ID=PRODUCT_TABLE.PRODUCT_ID


SELECT *
FROM BRAND.dbo.ITEM_TABLE
LEFT JOIN
PRODUCT.dbo.PRODUCT_TABLE
ON 
ITEM_TABLE.ITEM_ID=PRODUCT_TABLE.PRODUCT_ID


ANS 2=>
SELECT *
FROM BRAND.dbo.ITEM_TABLE
RIGHT JOIN
PRODUCT.dbo.PRODUCT_TABLE
ON 
ITEM_TABLE.ITEM_ID=PRODUCT_TABLE.PRODUCT_ID


SELECT *
FROM BRAND.dbo.ITEM_TABLE
CROSS JOIN
PRODUCT.dbo.PRODUCT_TABLE

ANS 3=>
SELECT ITEM_DESCRIPTION,PRODUCT
FROM BRAND.dbo.ITEM_TABLE
FULL JOIN
PRODUCT.dbo.PRODUCT_TABLE
ON 
ITEM_TABLE.ITEM_ID=PRODUCT_TABLE.PRODUCT_ID
WHERE Gross_Sales=13320.00

ANS 4=>
SELECT
    ITEM_DESCRIPTION,
    LEFT(ITEM_DESCRIPTION, CHARINDEX(' ', ITEM_DESCRIPTION + ' ') - 1) AS ITEM_DEC1,
    LTRIM(SUBSTRING(ITEM_DESCRIPTION, CHARINDEX(' ', ITEM_DESCRIPTION + ' '), LEN(ITEM_DESCRIPTION))) AS ITEM_DEC2
FROM ITEM_TABLE;