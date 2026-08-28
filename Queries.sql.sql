-- ==========================================================================
-- Part 1 : Database Creation (DDL)
-- ==========================================================================
-- 1.1 : Create a database named OlympicsDB. 
CREATE DATABASE IF NOT EXISTS OlympicsDB ;
-- 1.2 : Use the OlympicsDB database.
USE OlympicsDB ;
-- 1.3 : Create a table named olympics with appropriate data types. 
CREATE TABLE IF NOT EXISTS olympics 
    (player_id INT,
    name VARCHAR(100),
    sex CHAR(1),
    team VARCHAR(100),
    noc CHAR(3),
    year SMALLINT,
    season VARCHAR(10),
    city VARCHAR(50),
    sport VARCHAR(100),
    event VARCHAR(150),
    medal VARCHAR(10));
-- 1.4 : Set player_id as the Primary Key.
ALTER TABLE olympics ADD PRIMARY KEY (player_id) ;
-- 1.5 : Add a NOT NULL constraint to the Name column.
ALTER TABLE olympics MODIFY name VARCHAR(100) NOT NULL;
-- 1.6 : Add a CHECK constraint so Season only allows 'Summer' or 'Winter'.
ALTER TABLE olympics MODIFY season VARCHAR(10) CHECK (season = "Summer" or season = "Winter") ;
-- 1.7 : Add a new column named Continent.  
ALTER TABLE olympics ADD continent VARCHAR(50) ;
-- 1.8 : Rename the column Name to Athlete_Name.
ALTER TABLE olympics CHANGE name athlete_name VARCHAR(100) ;  
-- ==========================================================================
-- Part 2 : Data Import
-- ==========================================================================
-- 2.1 : Verify that all records were imported successfully.
SELECT *
FROM olympics ; 
-- 2.2 : Count the total number of records.
SELECT COUNT(*) AS total_records
FROM olympics ;
-- 2.3 : Display the first 20 rows.
SELECT *
FROM olympics 
LIMIT 20 ;
-- ==========================================================================
-- Part 3 : Data Cleaning
-- ==========================================================================
-- 3.1 : Check for duplicate records.
SELECT 
      player_id, 
      athlete_name, 
      sex, 
      team, 
      noc, 
      year, 
      season, 
      city, 
      sport, 
      event, 
      medal, 
      continent, 
      COUNT(*) AS total_record
FROM olympics
GROUP BY 
       player_id, 
       athlete_name, 
       sex, 
       team, 
       noc, 
       year, 
       season, 
       city, 
       sport, 
       event, 
       medal, 
       continent
HAVING COUNT(*) > 1 ;
-- 3.2 : Find NULL values in every column.
SELECT *
FROM olympics
WHERE 
	 player_id IS NULL OR
	 athlete_name IS NULL OR
	 sex IS NULL OR
	 team IS NULL OR
	 noc IS NULL OR
	 year IS NULL OR
	 season IS NULL OR
	 city IS NULL OR
	 sport IS NULL OR
	 event IS NULL OR
	 medal IS NULL OR
	 continent IS NULL ;
-- 3.3 : Trim leading and trailing spaces from all text columns.
UPDATE olympics
SET athlete_name = TRIM(athlete_name),
    sex = TRIM(sex),
    team = TRIM(team),
    noc = TRIM(noc),
    season = TRIM(season),
    city = TRIM(city),
    sport = TRIM(sport),
    event = TRIM(event),
    medal = TRIM(medal) ;
-- 3.4 : Convert all athlete names to Proper Case.
UPDATE olympics 
SET athlete_name = CONCAT(UPPER(LEFT(athlete_name, 1)), LOWER(SUBSTRING(athlete_name, 2))) ;
-- 3.5 : Convert all NOC codes to uppercase.
UPDATE olympics 
SET noc = UPPER(noc) ;
-- 3.6 : Check whether Season contains invalid values.
SELECT season
FROM olympics
WHERE season <> "Summer" ;
-- 3.7 : Find blank athlete names.
SELECT athlete_name 
FROM olympics
WHERE athlete_name IS NULL ;
-- 3.8 :  Find records where Year is less than 1896.
SELECT  year
FROM olympics
WHERE year < 1896 ;
-- 3.9 : Check whether Medal contains unexpected values.
SELECT DISTINCT  medal
FROM olympics 
WHERE medal NOT IN ("Gold", "Silver", "Bronze", "No medal") 
            OR medal IS NULL ;
-- 3.10 : Standardize "No medal" to "No Medal".
UPDATE olympics
SET medal = "No Medal"
WHERE medal = "No medal" ;
-- ==========================================================================
-- Part 4 : Exploratory Data Analysis
-- ==========================================================================
-- 4.1 : Count total athletes.
SELECT COUNT(*) AS total_athletes
FROM olympics ;
-- 4.2 : Count distinct sports. 
SELECT DISTINCT sport
FROM olympics ;
-- 4.3 : Count distinct events.
SELECT DISTINCT event
FROM olympics ;
-- 4.4 : Count distinct countries (NOC).
SELECT DISTINCT noc
FROM olympics ; 
-- 4.5 : Find total Summer Olympics.
SELECT COUNT(*) AS total_summer_olympics, season
FROM olympics
WHERE season = "Summer" ; 
-- 4.6 : Find total Winter Olympics.
SELECT COUNT(*) AS total_winter_olympics, season
FROM olympics 
WHERE season = "Winter" ;
--  4.7 : Find first Olympic year in the dataset.
SELECT MIN(year) AS first_olympics_year 
FROM olympics ;
-- 4.8 : Find latest Olympic year.
SELECT MAX(year) AS latest_olympics_year 
FROM olympics ; 
-- 4.9 : Count athletes by gender. 
SELECT COUNT(*) AS total_athletes, sex
FROM olympics
GROUP BY sex ;
-- 4.10 : Count total medals awarded.
SELECT COUNT(*) AS total_medals_awarded
FROM olympics ;   
-- 4.11 : Find total Gold medals.
SELECT COUNT(*) AS total_gold_medal
FROM olympics ; 
-- 4.12 : Find number of events in each sport.
SELECT COUNT(*) AS number_of_events, sport
FROM olympics
GROUP BY sport ; 
-- ==========================================================================
-- Part 5 : Basic SQL
-- ==========================================================================
-- 5.1 : Display all athletes from India.
SELECT *
FROM olympics
WHERE noc = "IND";  
-- 5.2 : Display all female athletes.
SELECT *
FROM olympics
WHERE sex = "F" ; 
-- 5.3 : Display all Winter Olympic records.
SELECT *
FROM olympics
WHERE season = "Winter" ;  
-- 5.4 : Show athletes who won Gold medals. 
SELECT *
FROM olympics
WHERE medal = "Gold" ; 
-- 5.5 : Display athletes who participated in Basketball.
SELECT *
FROM olympics
WHERE sport = "Basketball" ;
-- 5.6 : Display athletes who participated after 2000.
SELECT *
FROM olympics
WHERE year > 2000 ;
-- 5.7 : Find all Olympic Games hosted in London.  
SELECT *
FROM olympics
WHERE city = "London" ; 
-- 5.8 : Display all athletes from China.
SELECT *
FROM olympics
WHERE  noc = "CHI" ;
-- 5.9 : Sort athletes alphabetically.
SELECT *
FROM olympics
ORDER BY athlete_name ASC ;
-- 5.10 : Sort Olympic years in descending order.
SELECT *
FROM olympics
ORDER BY year DESC ;
-- 5.11 : Display unique sports.
SELECT DISTINCT sport
FROM olympics ;
-- 5.12 : Display unique host cities.
SELECT DISTINCT city
FROM olympics ; 
-- 5.13 : Display distinct teams.
SELECT DISTINCT team
FROM olympics ; 
-- ==========================================================================
-- Part 6 : Intermediate SQL
-- ==========================================================================
-- 6.1 : Count athletes in each sport.
SELECT  
      sport, 
      COUNT(*) AS total_athletes
FROM olympics
GROUP BY sport ;
-- 6.2 : Count medals won by each country.
SELECT 
      noc, 
      COUNT(*) AS total_medal
FROM olympics
GROUP BY noc ;
-- 6.3 : Find countries with more than 100 medals.
SELECT 
      noc, 
      COUNT(medal) AS total_medal
FROM olympics
WHERE medal IN ("Gold", "Silver", "Bronze")
GROUP BY noc  
HAVING COUNT(*) > 100 
ORDER BY COUNT(medal) DESC ; 
-- 6.4 : Find sports having more than 500 participants.
SELECT 
      sport, 
      COUNT(team) AS total_team
FROM olympics
GROUP BY sport
HAVING COUNT(team) > 500 
ORDER BY COUNT(team) DESC ;
-- 6.5 : Find Olympic years having more than 1,000 athletes.
SELECT COUNT(DISTINCT player_id) AS total_athletes, year
FROM olympics
GROUP BY year
HAVING COUNT(DISTINCT player_id)  > 1000 
ORDER BY COUNT(DISTINCT player_id)  DESC ;
-- 6.7 : Find cities that hosted Olympics multiple times.
SELECT 
	  city, 
      COUNT(*) AS hosted_Olympics 
FROM olympics
GROUP BY city
HAVING COUNT(*) > 1 
ORDER BY city DESC ;
-- 6.8 : Display athletes whose names start with 'A'.
SELECT athlete_name
FROM olympics
WHERE athlete_name LIKE "A%" ;
-- 6.9 : Display athletes whose names end with 'n'.
SELECT athlete_name
FROM olympics
WHERE athlete_name LIKE "%n" ;
-- 6.10 : Find athletes whose names contain 'Singh'.
SELECT athlete_name
FROM olympics
WHERE athlete_name LIKE "%Singh%" ;   
-- 6.11 : Display all Gold medal winners from India.
SELECT  
      medal, 
      noc
FROM olympics
WHERE medal = "Gold" and noc = "IND" ; 
-- 6.12 : Count medals by gender.
SELECT 
      sex, 
	  COUNT(medal) AS total_medal
FROM olympics
WHERE medal IN ("Gold", "Silver", "Bronze")
GROUP BY sex ;
--  6.13 : Find sports with the highest number of events.
SELECT 
     sport, 
     COUNT(event) AS total_events
FROM olympics
GROUP BY sport
ORDER BY COUNT(event) DESC ;
-- 6.14 : Find sports played only in Summer Olympics.
SELECT 
      sport, 
      season
FROM olympics
WHERE season = "Summer"
GROUP BY sport ;
-- 6.15 : Find sports played only in Winter Olympics.
SELECT 
      sport, 
      season
FROM olympics
WHERE season = "Winter"
GROUP BY sport ;
-- 6.16 : Display countries participating in both Summer and Winter Olympics.
SELECT noc
FROM olympics
WHERE season IN ("Summer", "Winter")
GROUP BY noc
HAVING COUNT(DISTINCT season) = 2 ;
-- ==========================================================================
-- Part 7 : Advanced SQL
-- ==========================================================================
-- 7.1 : Find the athlete who participated in the highest number of Olympic events.
SELECT 
	 player_id,
     athlete_name,
     COUNT(DISTINCT event) AS total_events
FROM olympics
GROUP BY player_id, athlete_name
ORDER BY total_events DESC
LIMIT 1 ; 
-- 7.2 : Find the country (NOC) with the highest number of unique athletes.  
SELECT  
      noc,
      COUNT(DISTINCT player_id) AS total_athletes
FROM olympics
GROUP BY noc
ORDER BY total_athletes DESC
LIMIT 1 ;
-- 7.3 : Find the sport with the highest number of unique athletes.
SELECT 
      sport,
      COUNT(DISTINCT player_id) AS total_athletes
FROM olympics
GROUP BY sport
ORDER BY total_athletes DESC
LIMIT 1 ;
-- 7.4 : Find athletes who participated in more than one Olympic event.
SELECT 	
      athlete_name,
      COUNT(DISTINCT sport) AS unique_sports
FROM olympics
GROUP BY athlete_name
HAVING unique_sports > 1 
ORDER BY unique_sports DESC, athlete_name;
-- 7.5 : Find athletes who participated in more than five different Olympic years.
SELECT 
      athlete_name, 
      COUNT(DISTINCT year) AS different_olympic_years
FROM olympics
GROUP BY athlete_name 
HAVING different_olympic_years > 5 
ORDER BY different_olympic_years DESC, athlete_name ;
-- 7.6 : Find the first Olympic participation year for every country.
SELECT 
     noc,
     MIN(year) AS first_participation_year
FROM olympics
GROUP BY noc
ORDER BY first_participation_year, noc ;
-- 7.7 : Find the latest Olympic participation year for every athlete.
SELECT 
      athlete_name, 
      MAX(year) AS latest_participation_year
FROM olympics
GROUP BY athlete_name
ORDER BY latest_participation_year, athlete_name ;
-- 7.8 : Using a CTE, calculate the total number of unique athletes for each country.
WITH unique_athletes AS 
	 (SELECT 
            noc,
            COUNT(DISTINCT player_id) AS unique_athletes
      FROM olympics
      GROUP BY noc
      ORDER BY unique_athletes DESC)

SELECT *
FROM unique_athletes ;
-- 7.9 : Using a subquery, find sports having more athletes than the average number of athletes across sports. 
SELECT 
      sport,
      COUNT(DISTINCT player_id) AS total_athletes
FROM olympics
GROUP BY sport
HAVING COUNT(DISTINCT player_id)  > (SELECT COUNT(DISTINCT player_id) FROM olympics) / 
									(SELECT COUNT(DISTINCT sport) FROM olympics) ;
-- 7.10 : Find the top 10 countries by number of unique athletes.
SELECT 
      noc, 
      COUNT(DISTINCT player_id) AS unique_athletes
FROM olympics
GROUP BY noc
ORDER BY unique_athletes DESC
LIMIT 10 ;
-- ==========================================================================
-- Part 8 : Views
-- ==========================================================================















































