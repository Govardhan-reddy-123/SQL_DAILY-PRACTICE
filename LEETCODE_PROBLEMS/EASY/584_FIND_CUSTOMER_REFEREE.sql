
/*
=================================================
LeetCode SQL 50
=================================================

Problem Number :584
Problem Name   :find customer referee
Difficulty     :easy
Topic          :database

Problem Link   :https://leetcode.com/problems/find-customer-referee/

Approach:
   1. I observed the problem statement first 
   2. in that problem asked me to find out the persons who is not refered by 2 and null values should be come 
   3. then i used a simple condition where referee not equal to 2 or referee is null

=================================================
*/

-- SQL Solution
select name from customer
where referee_id !=2 or referee_id is null


/*
=================================================
Time Complexity: 429ms 
Space Complexity:0B (as per leetcode )

Status: accepted
Date:15-12-2026
=================================================
*/
