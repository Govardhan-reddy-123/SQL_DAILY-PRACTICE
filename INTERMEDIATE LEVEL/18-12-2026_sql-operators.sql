/*
DATE :- 18/12/2026

TOPIC :- CONDITIONAL OPEARATORS 
*/


-- COMPARITION OPERATORS

/*

WE USE THIS OPERATIONS TO COMAPARE THE TWO VALUES 

  COMAPRITON OPERATORS ---> (= , 
*/

-------------------------- ( "=" ) ---------------------------------

-- IT CHECKS THAT THE TWO VALUES ARE EQUAL OR NOT

-- RETRIEVE ALL CUSTOMERS WHO ARE FROM GERMANY 

SELECT *
FROM customers
WHERE country = ' GERMANY'

------------------------------------- (!= / <>) -----------------------------------

-- RETRIEVE ALL CUSTOMERS WHO ARE NOT FROM GERMANY 

SELECT * 
FROM customers
WHERE country <> 'GERMANY'


------------------------------------- (">") ---> GREATER THEN VALUE ---------------------------------------

-- RETRIEVE ALL CUSTOMERS score is greater then 500
SELECT * 
FROM customers
WHERE score > 500 


------------------------------------ (">=") -----> greater then or equal ----------------------------------
-- retrieve all customers whose score is greater then or equal to 500
select * 
from customers
where score >= 500

------------------------------------- ("<") ------> less then -------------------------------------------

-- retrieve all customers whose score is less then  500

select * 
from customers
where score <500

-------------------------------------- ("<=") -----> less then or equal to------------------------------

-- retrieve all customers whose score is less then or equal to 500

select * 
from customers
where score <= 500


-- LOGICAL OPERATIONS

/*
 THIS TYPE OF OPERATORS ARE USED TO COMPARE THE CONDITIONS

 WE USE THIS OPERATIONS ON THE MULTIPLE CODITIONS

 */



------------------------- ("AND") -------------------------------------

/*

AND OPERATOR IS USED TO GET OUTPUT WHEN THE GIVEN ALL CONDITION SATISFIED

*/

-- RETRIEVE ALL CUSTOMERS WHO ARE FROM USA AND HAVE A SCORE GREATER THEN 500

SELECT * 
FROM customers
WHERE country = 'USA' AND SCORE>500

---------------------------------------------- ("OR") ----------------------------------------

/*

OR OPERATOR SAYS AMONG THE ALL CONDITIONS ONE CONDITION SHOULD BE TRUE 

WHEN TWO CONDITION IS FALSE IT REMOVES THE RECORD FROM TABLE

*/

-- RETRIEVE ALL CUSTOMERS WHO ARE EITHER FROM USA OR HAVE A SCORE GREATER THEN 500

SELECT * 
FROM customers
WHERE country= 'USA' OR SCORE >500

-----------------------------------------------("NOT")-----------------------------------

/*

IT IS A REVERSE OPERATOR IT EXCLUDES THE MATCHING VALUES

*/


-- RETRIEVE ALL CUSTOMERS WITH SCORE NOT LESS THEN 500

SELECT * 
FROM customers
WHERE NOT SCORE<500


-- RANGE OPERATOR 

/*
THE VALUES IN THE RANGE 
*/

-------------------------------------- (BETWEEN) ----------------------------------

/*

IN BETWEEN OPERATOR
THE VALUES ALSO INCLUDED IN THE CONDITION

*/

-- RETRIEVE THE ALL CUSTOMERS WHOSE SCORE FALLS IN RANGE BETWEEN 100 AND 500

SELECT *
FROM customers
WHERE SCORE BETWEEN 100 AND 500



-- LOGICAL OPERATORS

/*

IT USED TO CHECK THE VALUES ARE THERE IN LIST OR NOT

*/

-------------------------------- (" IN ") ------------------------------------------

-- RETRIEVE ALL CUSTOMERS FROM EITHER GERMANY OR USA

SELECT * 
FROM customers
WHERE country IN ('GERMANY ' , 'USA') 


---------------------------------- ("NOT IN") ----------------------------------

-- RETRIEVE THE ALL CUSTOMERS WHO ARE NOT BELONGS TO GERMANY OR USA 

SELECT * 
FROM customers
WHERE COUNTRY NOT IN ('GERMANY' , 'USA')


-- SEARCH OPERATOR 

/*

WE USE TO FIND THE PATTERNS IN VALUE 

THERE ARE TWO OPEARATORS THEY ARE 
     1. ("%") ------> WE USE THIS WHEN THERE IS A VALUES MORE THEN ONE OR ZERO 

     2. ("-") --------> WE USE THIS WHEN THERE IS ONE VALUE 

*/

-- FIND THE ALL CUSTOMERS WHOSE FIRST NAME STARTS WITH 'M'

SELECT * 
FROM customers
WHERE FIRST_NAME LIKE 'M%'


-- FIND ALL CUSTOMERS WHOSE FIRST_NAME HAS 'R' IN 3RD POSITION

SELECT * 
FROM customers
WHERE FIRST_NAME LIKE '__R%'


