# 🏎️ Formula 1 Data Analytics Platform

An end-to-end Formula 1 analytics project built using **Python, PostgreSQL, Advanced SQL, and Power BI**. The project processes historical F1 race data through an ETL pipeline, stores it in a structured PostgreSQL database, performs analytical SQL queries, and presents the results through an interactive Power BI dashboard.


[DashBoard View](https://github.com/Shankar-K-6665/Formula-1-Data-Analytics-Platform/blob/main/Power%20BI/Screenshot's/F1_Race_Data_01.png)
---

## 📌 Project Overview

The platform analyzes:

* Driver performance
* Constructor performance
* Championship points
* Wins and podiums
* Race results
* DNFs and reliability
* Grid vs. finish performance
* Fastest-lap performance
* Season trends
* Driver–constructor relationships

### Data Flow

```text
Raw F1 Data
     ↓
Python ETL
     ↓
PostgreSQL
     ↓
Advanced SQL Analysis
     ↓
Power BI
     ↓
Interactive Dashboard
```

---

## 🛠️ Tech Stack

* **Python**
* **Pandas**
* **PostgreSQL**
* **Advanced SQL**
* **psycopg2**
* **python-dotenv**
* **Power BI**
* **DAX**
* **Git & GitHub**

---

## 🗄️ Database Design

The PostgreSQL database uses a **dimensional analytical model**.

### Dimension Tables

* `dim_driver`
* `dim_constructor`
* `dim_circuit`
* `dim_season`
* `dim_race`

### Fact Table

* `fact_race_result`

The fact table contains:

* Driver
* Constructor
* Race
* Grid position
* Finish position
* Points
* Race status
* Fastest-lap information

---

## 🔄 ETL Pipeline

The Python ETL pipeline performs:

1. Data extraction
2. Data cleaning
3. Data transformation
4. Data validation
5. Dimension loading
6. Fact loading
7. Database verification

---

## 📊 SQL Analytics

Advanced PostgreSQL queries are used for:

* Driver championship analysis
* Constructor championship analysis
* Driver performance
* Reliability and DNF analysis
* Grid vs. finish analysis
* Fastest-lap analysis
* Season analysis
* Ranking and window-function analysis
* Data-quality validation

### SQL Techniques

* JOINs
* CTEs
* Aggregations
* CASE statements
* Subqueries
* Window functions
* Ranking

---

## 📈 Power BI Dashboard

The Power BI dashboard provides interactive Formula 1 analysis.

### Key Metrics

* Total Drivers
* Total Races
* Total Wins
* Total Podiums
* Total Points
* Total DNFs

### Main Analysis

* Championship points by season
* Top drivers by points
* Top drivers by wins
* Top drivers by podiums
* Constructor championship performance
* Constructor reliability
* Average finish position
* Grid vs. finish performance
* Driver performance comparison
* Driver–constructor relationships
* Country-level wins
* Historical championship progression

### Advanced Visualizations

* Decomposition Tree
* Sankey Diagram
* Sunburst
* Chord Diagram
* Radar / Polar Chart
* Tachometer
* Dynamic KPI
* Bullet Chart
* Geographic Map
* Animated Bar Chart Race

### Filters

* Season
* Driver
* Constructor
* Circuit

---

## 🧮 Key DAX Measures

### Total Points

```DAX
Total Points =
SUM('public fact_race_result'[points])
```

### Total Races

```DAX
Total Races =
DISTINCTCOUNT('public fact_race_result'[race_id])
```

### Total Drivers

```DAX
Total Drivers =
DISTINCTCOUNT('public fact_race_result'[driver_id])
```

### Total Wins

```DAX
Total Wins =
CALCULATE(
    COUNTROWS('public fact_race_result'),
    'public fact_race_result'[finish_position] = 1
)
```

### Total Podiums

```DAX
Total Podiums =
CALCULATE(
    COUNTROWS('public fact_race_result'),
    'public fact_race_result'[finish_position] <= 3
)
```

### Total DNFs

```DAX
Total DNFs =
CALCULATE(
    COUNTROWS('public fact_race_result'),
    NOT CONTAINSSTRING(
        'public fact_race_result'[status],
        "Lap"
    ),
    'public fact_race_result'[status] <> "Finished"
)
```

---

## 📁 Project Structure

```text
Formula-1-Data-Analytics-Platform/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── etl/
│   ├── database.py
│   ├── extract_circuits.py
│   ├── extract_constructors.py
│   ├── extract_drivers.py
│   ├── extract_race_results.py
│   ├── extract_races.py
│   ├── extract_seasons.py
│   ├── load_dimensions.py
│   ├── load_race_results.py
│   └── load_races.py
│
├── notebooks/
│   └── Data_Exploration.ipynb
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_constraints.sql
│   ├── 03_indexes.sql
│   ├── 04_views.sql
│   ├── 05_queries.sql
│   ├── 06_data_quality.sql
│   ├── 07_analysis_queries.sql
│   ├── 08_driver_championship.sql
│   ├── 09_constructor_championship.sql
│   ├── 10_driver_performance.sql
│   ├── 11_reliability_analysis.sql
│   ├── 12_grid_vs_finish.sql
│   ├── 13_fastest_lap_analysis.sql
│   ├── 14_season_analysis.sql
│   ├── 15_window_functions.sql
│   └── 16_final_verification.sql
│
├── src/
│   ├── analysis.py
│   └── db_connection.py
│
├── Formula 1 Data Analytics Platform.pbix
├── requirements.txt
├── README.md
└── .gitignore
```

---

## 🚀 Setup

### Clone Repository

```bash
git clone https://github.com/Shankar-K-6665/Formula-1-Data-Analytics-Platform.git
cd Formula-1-Data-Analytics-Platform
```

### Create Virtual Environment

```bash
python -m venv venv
```

**Windows:**

```bash
venv\Scripts\activate
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Create PostgreSQL Database

```sql
CREATE DATABASE f1_analytics;
```

### Configure Environment Variables

Create a `.env` file:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=f1_analytics
DB_USER=postgres
DB_PASSWORD=your_password
```

> **Note:** Do not commit `.env` or database credentials to GitHub.

### Run ETL

Execute the Python ETL scripts to load the PostgreSQL database.

### Run SQL Analysis

Execute the SQL files from the `sql/` directory.

### Connect Power BI

Connect Power BI to:

```text
PostgreSQL → f1_analytics
```

Load the required tables and open the Power BI report.

---

## 🔍 Data Validation

The project includes validation for:

* Missing driver references
* Missing constructor references
* Missing race references
* Invalid finishing positions
* Referential integrity
* Duplicate records
* Fact and dimension consistency

---

## 👨‍💻 Author

**Shankar K.**

B.E. Artificial Intelligence & Machine Learning

GitHub: https://github.com/Shankar-K-6665
