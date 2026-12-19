/*

												DATE :- 19/12/2026
                                                TOPICS :- BASIC JOINS

*/

------------------------------ JOINS -----------------------------

/*

JOINS ARE USED TO COMBINE THE TABLES 

DATA ENRICHMENT "GETTING EXTRA DATA "

CHECKING FOR A EXISTENCE 

TYPES OF JOINS :- 
      
      1. NO JOIN
      2. INNER JOIN
      3. LEFT JOIN
      4. RIGHT JOIN
      5. FULL JOIN


*/

-------------------------------------- NO JOIN ---------------------------------

/*

RETURNS DATA FROM TABLES WITHOUT COMBINING THEM

*/

-- RETRIEVE ALL DATA FROM CUSTOMERS AND ORDERS IN TWO DIFFERENT RESULTS 

SELECT * 
FROM CUSTOMERS

SELECT * 
FROM ORDERS;



------------------------------------ ("INNER JOIN") --------------------------------
/*

RETURNS ONLY MATCHING ROWS FROM BOTH TABLES
 
   SYNTAX :-  A AND B ARE TWO TABLES 
           SELECT * FROM A INNER JOIN B ON A.KEY = B.KEY 
*/

-- GET ALL CUSTOMERS ALONG WITH THEIR ORDERS BUT ONLY FOR CUSTOMERS WHO HAVE PLACED AN ORDER 

SELECT C.id,C.first_name , O.order_id , O.sales 
FROM customers C
INNER JOIN ORDERS O
ON C.ID = O.customer_id


------------------------------- (LEFT JOIN ) -------------------------------------------

/*

RETURNS ALL ROWS FROM LEFT AND ONLY MATCHING FROM RIGHT 

  SYNTAX :-
       SELECT * FROM A LEFT JOIN B ON A.KEY = B.KEY

*/

-- GET ALL CUSTOMERS ALONG WITH THEIR ORDERS INCLUDING THOSE WITHOUT ORDERS 

SELECT 
C.ID ,
C.first_name,
O.ORDER_ID,
O.SALES
FROM customers AS C 
LEFT JOIN orders AS O 
ON C.id = O.customer_id


---------------------------------- (RIGHT JOIN ) -----------------------

/*

RETURNS ALL THE ROWS FROM RIGHT AND ONLY MATCHING FROM LEFT TABLE 

*/

-- GET ALL CUSTOMERS ALONG WITH THEIR ORDERS INCLUDING ORDERS WITHOUT MATCHING CUSTOMERS 

SELECT 
C.ID ,
C.first_name,
O.ORDER_ID,
O.SALES
FROM customers AS C 
RIGHT JOIN orders AS O 
ON C.id = O.customer_id


-- GET ALL CUSTOMERS ALONG WITH THEIR ORDERS INCLUDING ORDERS WITHOUT MATCHING CUSTOMERS ( USING LEFT JOIN )

SELECT 
C.ID ,
C.first_name,
O.ORDER_ID,
O.SALES
FROM orders AS O 
LEFT JOIN customers AS C
ON C.id = O.customer_id

------------------------------------ ( FULL JOIN ) -------------------------------

/*

RETURNS ALL ROWS FROM BOTH TABLES 
  

*/

-- GET ALL CUSTOMERS AND ALL ORDERS EVEN IF THERE IS NO MATCH

SELECT 
C.ID ,
C.first_name,
O.ORDER_ID,
O.SALES
FROM customers AS C 
FULL JOIN orders AS O 
ON C.id = O.customer_id








































































































































































