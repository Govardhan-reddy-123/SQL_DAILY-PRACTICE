
problem link :- https://www.hackerrank.com/challenges/more-than-75-marks/problem?isFullScreen=true

problem name :- marks higher than 75 

solution :-
               SELECT name
               FROM students
               WHERE marks > 75
               ORDER BY RIGHT(name, 3) aSC, id ASC;


-------------------------------------------------------------------------------------------------------

problem link :- https://www.hackerrank.com/challenges/salary-of-employees/problem?isFullScreen=true

problem name :- employee salary 

solution :- 

 		select 
   		   name 
		from employee 
		where salary > 2000 and months<10 
		order by employee_id asc

----------------------------------------------------------------------------

problem link :- https://www.hackerrank.com/challenges/average-population/problem?isFullScreen=true

problem name :- average population

solution:- 
 
          select 
             avg(population)
          from city 

--------------------------------------------------------------------------

problem link :- https://www.hackerrank.com/challenges/japan-population/problem?isFullScreen=true

problem name :- Japan population

solution :- 

          select
             sum(population)
	  from city 
          where countrycode ='jpn'



--------------------------------------------------------------------------

problem link :- https://www.hackerrank.com/challenges/population-density-difference/problem?isFullScreen=true

problem name :- population density difference 

solution:- 
 		select 
   		   (max(population)- min(population))
		from city 
 		

--------------------------------------------------------------------------

