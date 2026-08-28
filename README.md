# Sports Analytics — Olympics SQL Project

## Project Overview

This project focuses on **Sports Analytics using SQL** with an Olympic Games dataset. The objective is to analyze athletes, countries, sports, events, Olympic seasons, host cities, and medals using **MySQL**.

The project follows a structured SQL workflow, starting from database and table creation, followed by data import, data cleaning, exploratory analysis, and progressively more advanced SQL queries.

The SQL script creates an `OlympicsDB` database and an `olympics` table containing athlete and Olympic participation information.

---

## Project Objectives

- Create and structure an Olympics database using SQL.
- Clean and standardize Olympic data.
- Explore athletes, sports, countries, events, and Olympic years.
- Analyze medal-related information.
- Compare Summer and Winter Olympics.
- Identify countries and sports with high participation.
- Find athletes with extensive Olympic participation.
- Practice intermediate and advanced SQL concepts.
- Use CTEs and subqueries for analytical problems.
- Build a foundation for sports analytics dashboards and reports.

---

## Dataset Structure

The main table used in this project is:

### `olympics`

| Column | Data Type | Description |
|---|---|---|
| `player_id` | INT | Unique athlete/player identifier |
| `athlete_name` | VARCHAR(100) | Athlete name |
| `sex` | CHAR(1) | Athlete gender |
| `team` | VARCHAR(100) | Team name |
| `noc` | CHAR(3) | National Olympic Committee code |
| `year` | SMALLINT | Olympic year |
| `season` | VARCHAR(10) | Summer or Winter |
| `city` | VARCHAR(50) | Host city |
| `sport` | VARCHAR(100) | Sport name |
| `event` | VARCHAR(150) | Olympic event |
| `medal` | VARCHAR(10) | Medal result |
| `continent` | VARCHAR(50) | Continent |

The table structure and constraints are defined in the SQL project file.

---

## Tools & Technologies

- **MySQL**
- **MySQL Workbench**
- **SQL**
- GitHub

### SQL Concepts Used

- DDL
- `CREATE DATABASE`
- `CREATE TABLE`
- `ALTER TABLE`
- Primary Keys
- `NOT NULL`
- `CHECK`
- Data Import Validation
- Data Cleaning
- `TRIM()`
- `UPPER()`
- `LOWER()`
- `CONCAT()`
- `COUNT()`
- `COUNT(DISTINCT)`
- `MIN()`
- `MAX()`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `LIKE`
- `WHERE`
- Subqueries
- CTEs
- Aggregation
- Filtering
- Data Exploration

---

## Project Workflow

### 1. Database & Table Creation

The project begins by creating the `OlympicsDB` database and selecting it for use.

The `olympics` table is then created with appropriate data types. A primary key is added to `player_id`, `athlete_name` is made `NOT NULL`, and a `CHECK` constraint is applied to the `season` column.

---

### 2. Data Import

After creating the database and table, the imported data is validated by:

- Displaying records
- Counting total records
- Checking the first 20 rows

These checks help confirm that the dataset has been loaded correctly. 

---

### 3. Data Cleaning

Several data-quality checks and transformations are performed.

#### Cleaning tasks include:

- Checking for duplicate records
- Finding NULL values
- Removing leading and trailing spaces
- Standardizing athlete names
- Converting NOC codes to uppercase
- Checking invalid Olympic seasons
- Checking blank athlete names
- Validating Olympic years
- Checking unexpected medal values
- Standardizing `"No medal"` to `"No Medal"`

These cleaning operations are implemented directly in SQL. 

---

### 4. Exploratory Data Analysis

The EDA section explores the overall structure and distribution of the Olympic data.

Questions explored include:

- Total number of athletes
- Number of sports
- Number of events
- Number of participating countries
- Summer Olympic records
- Winter Olympic records
- First Olympic year
- Latest Olympic year
- Athlete count by gender
- Total medals
- Gold medal information
- Number of events in each sport

---

### 5. Basic SQL Analysis

Basic analysis includes filtering and sorting Olympic records.

Examples:

- Athletes from India
- Female athletes
- Winter Olympic records
- Gold medal winners
- Basketball participants
- Athletes participating after 2000
- Olympics hosted in London
- Athletes from China
- Alphabetically sorted athletes
- Olympic years in descending order
- Unique sports
- Unique host cities
- Unique teams

---

### 6. Intermediate SQL Analysis

The intermediate section focuses on grouping, aggregation, filtering, and pattern matching.

Examples include:

- Athletes in each sport
- Medals by country
- Countries with more than 100 medals
- Sports with more than 500 participants
- Olympic years with more than 1,000 athletes
- Cities hosting Olympics multiple times
- Athlete names beginning with `A`
- Athlete names ending with `n`
- Athletes whose names contain `Singh`
- Gold medal winners from India
- Medals by gender
- Sports with the highest number of events
- Sports belonging to Summer or Winter Olympics
- Countries participating in both Summer and Winter Olympics

---

### 7. Advanced SQL Analysis

The advanced section introduces more analytical SQL techniques.

The project includes queries to identify:

- Athlete with the highest number of Olympic events
- Country with the highest number of unique athletes
- Sport with the highest number of unique athletes
- Athletes participating in multiple sports
- Athletes participating across more than five Olympic years
- First Olympic participation year for each country
- Latest Olympic participation year for each athlete
- Unique athletes by country using a CTE
- Sports with athlete counts above the average
- Top 10 countries by unique athlete participation

---

## Key Analytical Areas

This project can be used to study:

### Athlete Analysis
- Athlete participation
- Gender distribution
- Multi-sport participation
- Long-term Olympic participation

### Country Analysis
- Country participation
- Unique athletes by country
- Medal counts by country
- First participation year

### Sport Analysis
- Number of athletes per sport
- Number of events per sport
- Most participated sports
- Summer vs Winter sports

### Olympics Analysis
- Olympic years
- Host cities
- Summer vs Winter Games
- Historical participation trends

### Medal Analysis
- Medal counts
- Gold medal winners
- Country-wise medal analysis
- Gender-wise medal analysis

---

## Project Files

```text
Sports-Analytics/
│
├── Queries.sql.sql
└── README.md
```

### `Queries.sql.sql`

Contains the SQL queries for:

- Database creation
- Table creation
- Data validation
- Data cleaning
- Exploratory Data Analysis
- Basic SQL
- Intermediate SQL
- Advanced SQL
- CTEs
- Subqueries

---

## How to Run the Project

### Step 1: Install MySQL

Install **MySQL Server** and **MySQL Workbench**.

### Step 2: Open the SQL File

Open:

```text
Queries.sql.sql
```

in MySQL Workbench.

### Step 3: Create the Database

Run:

```sql
CREATE DATABASE IF NOT EXISTS OlympicsDB;
USE OlympicsDB;
```

### Step 4: Create the Table

Run the table creation and constraint queries provided in the SQL file.

### Step 5: Import the Dataset

Import the Olympic dataset into the `olympics` table.

### Step 6: Run the Queries

Execute the SQL queries section by section, starting with:

1. Database & Table Creation
2. Data Import
3. Data Cleaning
4. Exploratory Data Analysis
5. Basic SQL
6. Intermediate SQL
7. Advanced SQL

---

## Business & Sports Insights

This project demonstrates how SQL can be used to answer real-world sports analytics questions such as:

- Which countries have the largest athlete participation?
- Which sports attract the most athletes?
- Which countries participate in both Olympic seasons?
- Which athletes have participated across many Olympic years?
- Which sports have the highest number of events?
- Which countries have won the most medals?
- How has Olympic participation changed over time?
- 
---

## Skills Demonstrated

By completing this project, the following skills are demonstrated:

- Database creation
- Relational table design
- Data cleaning with SQL
- Data validation
- Exploratory Data Analysis
- Aggregation and grouping
- Filtering and sorting
- Pattern matching
- Subqueries
- Common Table Expressions (CTEs)
- Sports data analysis
- Analytical thinking
- SQL-based reporting

---

## Author

**Divyanshi Sagal**

---

## Project Highlights

> A SQL-based Sports Analytics project designed to explore Olympic participation, athletes, sports, countries, events, host cities, and medals using MySQL.

If you find this project useful, feel free to ⭐ the repository!
