-- START OF FILE
-- ============================================================================
--
--	        ===================================
--
--          INDEPENDENT CINEMAS -- ASSIGNMENT 2
--
--          ===================================
--
-- TASK ONE - Insertion of data ( 3 parts )
-- TASK TWO - Queries ( 7 in total )
--
-- PLESE READ THIS DOCUMENT CAREFULLY.
-- -----------------------------------
--
-- BEFORE YOU START you must check you have completed the following:
-- 
--  0 Download MICE_Table_and_Data.sql from CANVAS. It is available
--    from the assignment description window
--  0 Upload and run script (F5) on MICE_Table_and_Data.sql in an
--    SQL Developer worksheet.
--    You should see the following output:
--
-- Dropping Tables ...
-- Create Tables ...
--  ... A2_CINEMA
--  ... A2_STAFF
--  ... A2_CINEMA (FK Manager added)
--  ... A2_SCREEN
--  ... A2_FILM
--  ... A2_SHOWING
--  ... A2_PERFORMANCE
 
-- All tables created.

-- Populate Tables ...
--  ... A2_Cinema
--  ... A2_Staff
--  ... A2_Film
--  ... A2_Screen
--  ... A2_Showing
--  ... A2_Performance
--
-- All tables populated.
--
--  0 Confirm that 6 new tables exist all starting in A2_ and they contain data
--
--  0 PLEASE NOTE: all tables referenced in your inserts and queries must start
--    with A2_ . This distinguishes them from previous tables and they all appear
--    in a group on the SQL Developer connections window.
--
--  0 Check each table contains data records. The number of records in each is
--    given above as reported when running MICE_Table_and_Data.sql.
--
--  0 ONLY once you are happy with the tables and data, should you progress to
--    the two tasks:
--
--
-- TASK ONE - ADDING DATA - 16 marks in total
-- ======================
--
-- You must add data as specified below to that already inserted into the 6 table
-- schema. THINK about ALL records that need to be created.
--
-- DO NOT remove any existing records
--
-- ADD the following:
--
--  1 - Create a yourself as a member of staff which includes your name and where
--      the Employee_No is your SRN. The remaining attributes can be data you make
--      up (In order to not breach GDPR regulations, please DO NOT use actual
--      values for personal data). There should be no duplication between your SRN
--      and the data in the dataset, but if this does occur, add 1 to your SRN.
--
--      You can choose which cinema you are employed at unsupervised!!
--                                                                  [ 4 marks ]
--
--  2 - Create two showings at a cinema and screen within the database, of your
--      choice.
--
--      Showing 1 MUST contain a single performance of a new film which you must
--      also add to the film table. 
--						  						                    [ 6 marks ]
--
--  3 - Showing 2 MUST contain four performances of a film already in the
--      database showing on consecutive days.
--								  				                    [ 6 marks ]
--
--
--  NOTES:
--	Its a good idea to store your final working INSERT commands in a script file
--
--	If during this process, you corrupt the dataset, go back and use the
--  script downloaded to reset the original tables and data
--
--	Once you are happy ALL INSERTS are correct, it may be a good idea to
--  run the two scripts ( my supplied dataset and your insert commands) again
--  to reset and refresh the dataset before starting Task 2
--
-- END OF ASSIGNMENT TASK ONE ----------------------------------------------------
--
--
-- TASK TWO - QUERYING  [ 12 marks per query ] 84 in total
-- ===================
--
-- For this task use SQL Developer to build queries that provide the correct
-- answer to the question asked. Once the query is correct, COPY THE CODE INTO
-- THE SPACES PROVIDED. Answer as many questions if you can.
--
-- Hints are provided to help you understand what is needed
--
-- Solution Tests indicate how the output should appear if correct and contains
-- formatting guidance.
--
-- Submission instructions are given at the end of this file.
--
--
-- QUESTION 1
-- ==========
--
-- Produce a list of film names which have a date of release this century.  
-- 
-- Solution Test: 6 Films meet this criteria
--
-- FILM_NAME                                                                       
-- ---------------------------
-- Black Panther
-- Parasite
-- Avengers: Endgame
-- Knives Out
-- Us
-- Get Out
--
-- Type your query below:
SELECT Film_Name
from A2_FILM
WHERE Year_released >= TO_DATE('01/01/2000','DD/MM/YYYY');


-- QUESTION 2
-- ==========
--
-- Use a nested select statement to provide the full name and adress details of the cinemas
-- managed by the staff called Claire Wilson and Coren O'Halloran (DO NOT manually lookup
-- their Employee Numbers.)
-- 
-- Solution Test: 
-- CINEMA_NAME                                        LOCATION                                                                                            
-- -------------------------------------------------- -----------------------------------
-- The Glory Showhouse                                16, Leevale Drive, Linton                                                                           
-- Masterton Multiplex                                11, High Street, Masterton
--
-- Type your query below:
SELECT Cinema_Name, Location
FROM A2_CINEMA
WHERE MANAGER IN (
      SELECT Employee_NO
      FROM a2_STAFF
      WHERE Full_Name IN ('Claire Wilson','Coren O''Halloran')
);

-- QUESTION 3
-- ==========
--
-- Write a report of all films shown in August 2025 more than 16 times, give the films name,
-- how many performances of these films there were and how much those films took in total
-- over that period. List the films by the film that took the most money first, and provide
-- meaningful headings to the columns in the output as shown in the Solution Test below.
--
-- Hint: 
--
-- Solution Test:

-- FILM_NAME                   Performances Total Takings         
-- --------------------------- ------------ ----------------------
-- It Happened One Night       39               �63,571 
-- Modern Times                38               �58,332 
-- Parasite                    23               �37,195 
-- Knives Out                  22               �34,362 
-- Citizen Kane                25               �32,711 
-- The Wizard of Oz            18               �21,716 
-- Avengers: Endgame           18               �17,081
--
-- Type your query below:
SELECT f.Film_Name, 
       COUNT(p.Showing_No) AS "Performances", 
       TO_CHAR(SUM(p.Takings), '99,999') AS "Total Takings"
FROM A2_FILM f
JOIN A2_SHOWING s ON f.Film_No = s.Film_No
JOIN A2_PERFORMANCE p ON s.Showing_No = p.Showing_No
WHERE p.Performance_Date BETWEEN TO_DATE('01/08/2025','DD/MM/YYYY') AND TO_DATE('31/08/2025','DD/MM/YYYY')
GROUP BY f.Film_Name
HAVING COUNT(p.Showing_No) > 16
ORDER BY SUM(p.Takings) DESC;

-- QUESTION 4
-- ==========
--
-- Report how much each cinema took on the 12th August 2025, the report should
-- include the name of the cinema and the value of the takings in the report.
-- Order by highest takings first. The output should also be formatted as
-- shown below.
--
-- Solution Test: 
--
-- Cinema                         Takings on August 12  
-- ------------------------------ ----------------------
-- Masterton Multiplex            �5,731 
-- The Glory Showhouse            �2,424 
-- Grange Cinema                  �1,974 
-- Treban Picturehouse            �1,719 
-- Marvale Rex                    �1,005
--
-- Hint: Use the format operator (L) to create the use of the �
-- symbol.
--
-- Type your query below:
SELECT c.Cinema_Name AS "Cinema", 
       TO_CHAR(SUM(p.Takings), 'L99,999') AS "Takings on August 12"
FROM A2_CINEMA c
JOIN A2_SHOWING s ON c.Cinema_Name = s.Cinema
JOIN A2_PERFORMANCE p ON s.Showing_No = p.Showing_No
WHERE p.Performance_Date = TO_DATE('12/08/2025', 'DD/MM/YYYY')
GROUP BY c.Cinema_Name
ORDER BY SUM(p.Takings) DESC;


-- QUESTION 5
-- ==========
--  
-- Which were the showings with the most performances? In which cinema were,
-- they shown, on which screen and how many performances were there starting
-- on which date. Format the output as given below:
--
-- Hint: Reserach the formatting operators fm and th
--
-- Solution Test: 
--
-- Cinema                                                 Screen Performances Started on                                                                     
-- -------------------------------------------------- ---------- ------------ -------------------------------------------------------------------------------
-- Marvale Rex                                                 1            9 Friday, September 3rd                                                          
-- Treban Picturehouse                                         2            9 Monday, August 9th                                                             
-- Treban Picturehouse                                         1            9 Monday, September 20th                                                         
-- Odeon on the Hill                                           2            9 Sunday, August 15th
--
-- Type your query below:
SELECT s.Cinema AS "Cinema",
       s.Screen AS "Screen",
       COUNT(*) AS "Performances",
       TO_CHAR(MIN(p.Performance_Date), 'Day, Month fmDdth') AS "Started on"
FROM A2_SHOWING s
JOIN A2_PERFORMANCE p ON s.Showing_No = p.Showing_No
GROUP BY s.Showing_No, s.Cinema, s.Screen
HAVING COUNT(*) = (
    SELECT MAX(COUNT(*))
    FROM A2_PERFORMANCE
    GROUP BY Showing_No
)
ORDER BY s.Cinema;


-- QUESTION 6
-- ==========
--  
-- Produce a report for all showings of "Casablanca", providing the film name,
-- in which cinema each showing took place and the takings per seat available
-- and takings per person attending.
--
-- Hint: Use the total takings and the total capacity to determine the average
--       not the AVG function. Use formatting to limit the decimal places to 2.
--
-- Solution Test: 
-- FILM_NAME  CINEMA                                             Takings per seat Takings per person   
-- ---------- -------------------------------------------------- ---------------- ------------------
-- Casablanca Marvale Rex                                                   �9.62             �12.81 
-- Casablanca The Glory Showhouse                                          �12.14             �12.67 
-- Casablanca Treban Picturehouse                                          �10.87             �13.31 
-- Casablanca Grange Cinema                                                �15.02             �19.25 
--
-- Type your query below:
SELECT f.Film_Name AS "FILM_NAME",
       s.Cinema AS "CINEMA",
       TO_CHAR(SUM(p.Takings) / SUM(sc.Capacity), '99.99') AS "Takings per seat",
       TO_CHAR(SUM(p.Takings) / SUM(p.Attendees), '99.99') AS "Takings per person"
FROM A2_FILM f
JOIN A2_SHOWING s ON f.Film_No = s.Film_No
JOIN A2_SCREEN sc ON s.Cinema = sc.Cinema AND s.Screen = sc.Screen
JOIN A2_PERFORMANCE p ON s.Showing_No = p.Showing_No
WHERE f.Film_Name = 'Casablanca'
GROUP BY f.Film_Name, s.Cinema
ORDER BY "Takings per person";


-- QUESTION 7
-- ==========
--
-- Create a single line report containing YOUR details as entered on the database
-- in the following format:
--
-- Fullname                        Address                                                   Employed for                                                                       
-- ------------------------------- --------------------------------------------------------- ---------------------------
-- Leon Marvin                     The Marches, Teal Avenue, Lindon                          9y 10m                                                                             
--	Fullname         Address                              Employed for                                                                    
--
-- Where 9y 10m indicates you has been employed for 9 complete years
-- plus 10 complete months at the time the query is run
--
-- Hint: 
--
-- https://docs.oracle.com/cd/E11882_01/server.112/e41084/functions002.htm#SQLRF51178
--
-- Type your query below:
SELECT Full_Name AS "Fullname",
       Address AS "Address",
       FLOOR(MONTHS_BETWEEN(SYSDATE, Date_Joined)/12) || 'y ' || 
       FLOOR(MOD(MONTHS_BETWEEN(SYSDATE, Date_Joined), 12)) || 'm' AS "Employed for"
FROM A2_STAFF
WHERE Employee_No = '24108199';


-- END OF ASSIGNMENT TASK TWO ---------------------------------------------------

-- SUBMISSION REQUIREMENTS
-- =======================
--
-- Once your queries are tested and the final code placed in the file above in
-- the appropriate places, the following should be done in order to meet the
-- submission requirements.
--
-- MARKS WILL BE DEDUCTED FOR FAILURE TO FOLLOW THESE INSTRUCTIONS.
--
--  1  Rename this file in the following format:
--
--			aa99aaa-Ass2-solutions.sql
--
--     where the aa99aaa is replaced by YOUR Oracle username
--
--     DO NOT include your INSERT commands from TASK 1
--
--  2  Open this file in an SQL Worksheet in SQL Developer, clear the Script
--     Output window using the eraser icon, and ensure your 6 table schema on
--     YOUR Oracle account is correct and includes your entered data.
--
--  3  Use the "Run Script (F5)" icon (sheet of paper with small green triangle)
--     to run your script completely. Ensure all commands are run.
--
--  4  The output produced in the Script Output pane should be saved by clicking
--     on the floppy disk icon, use the popup window to save the file as
--     aa99aaa-Ass2-output.txt, again relacing aa99aaa with your username.
--
--  5  Double check both the aa99aaa-Ass2-solutions.sql and
--     aa99aaa-Ass2-output.txt files, then upload them onto CANVAS in the
--     Assignment 2 point.
--
--  6  Congratualations, you are done! Make sure your ORACLE account contains
--     the correct set of six tables, do not delete them until you have obtained
--     your final grade for the module.
--
-- ============================================================================
-- END OF FILE 


