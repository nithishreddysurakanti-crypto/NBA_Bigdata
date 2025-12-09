# **README.md — NBA Players Performance Analysis (Big Data Project)** 


#  NBA Players Performance – Big Data Analytics Project  
### Databricks (Free Edition) | PySpark | Spark SQL | Lakeview Dashboards

---

##  1. Project Overview

This project analyzes **NBA player performance statistics** using a complete Big Data workflow in **Databricks Free Edition**, powered by **PySpark**, **Spark SQL**, and **Lakeview Dashboards**.

The goal is to extract insights about:

- Player performance distribution (points, rebounds, assists)  
- How player attributes (age, height, weight) relate to performance  
- Team-wise overall performance  
- Efficiency metrics such as True Shooting %, Usage %, Net Rating  

The workflow includes:

- Data ingestion  
- Cleaning & feature engineering  
- Exploratory analysis with PySpark & SQL  
- KPI-driven dashboard creation  
- Global filters for interactive analytics  
- GitHub documentation

This dataset is ideal for sports analytics and decision-making.

---

##  2. Dataset Description

**File:** `nba_players.csv`

### Columns:
| Column | Description |
|--------|-------------|
| player_name | Player’s full name |
| team_abbreviation | Team code |
| age | Player age |
| player_height | Height (cm) |
| player_weight | Weight (kg) |
| college | College attended |
| country | Player nationality |
| draft_year | Draft year |
| draft_round | Draft round |
| draft_number | Draft pick number |
| gp | Games played |
| pts | Points per game |
| reb | Rebounds per game |
| ast | Assists per game |
| net_rating | Net performance rating |
| oreb_pct | Offensive rebound % |
| dreb_pct | Defensive rebound % |
| usg_pct | Usage percentage |
| ts_pct | True Shooting Percentage |
| ast_pct | Assist Percentage |
| season | NBA season |

---

##  3. Technologies Used

- Databricks Free Edition  
- PySpark DataFrames  
- Spark SQL  
- Databricks Lakeview Dashboards  
- Lakehouse storage  
- GitHub  

---

##  4. Data Pipeline

### **4.1 Ingestion**

Performed in `01_ingest_and_clean_nba.ipynb`

Steps:
1. Upload the CSV file into Databricks.  
2. Create raw table:

```

nba_final.default.raw_nba

````

---

### **4.2 Cleaning & Feature Engineering**

Performed inside the same notebook.

#### ✔ Convert numeric columns to correct types
```python
df = (
    df_raw
    .withColumn("age", col("age").cast("int"))
    .withColumn("player_height", col("player_height").cast("double"))
    .withColumn("player_weight", col("player_weight").cast("double"))
    .withColumn("pts", col("pts").cast("double"))
    .withColumn("reb", col("reb").cast("double"))
    .withColumn("ast", col("ast").cast("double"))
)
````

#### ✔ Create performance tiers

```python
df = df.withColumn(
    "performance_tier",
    when(col("pts") >= 20, "Star")
    .when(col("pts") >= 10, "Starter")
    .otherwise("Role Player")
)
```

#### ✔ Create age groups

```python
df = df.withColumn(
    "age_group",
    when(col("age") < 25, "Young")
    .when(col("age") < 30, "Prime")
    .when(col("age") < 35, "Veteran")
    .otherwise("Senior")
)
```

#### ✔ Handle missing values for advanced metrics

```python
df = df.fillna({
    "ts_pct": 0,
    "usg_pct": 0,
    "net_rating": 0
})
```

Final cleaned table saved as:

```
nba_final.default.clean_nba
```

All dashboard tiles and filters use **this same dataset**, ensuring global filtering works perfectly.

---

##  5. Exploratory Analysis

Performed in: `02_analysis_notebook.ipynb`

### **5.1 PySpark Insights**

#### Team-wise average points

```python
df.groupBy("team_abbreviation").agg(avg("pts")).show()
```

####  Correlation between height & rebounds

```python
df.stat.corr("player_height", "reb")
```

####  Distribution of performance tiers

```python
df.groupBy("performance_tier").count().show()
```

####  Top 10 players by net rating

```python
df.orderBy(col("net_rating").desc()).limit(10).show()
```

---

### **5.2 SQL Analysis (Stored in `sql_queries.sql`)**

#### 1️ Average points by team

```sql
SELECT team_abbreviation, AVG(pts) AS avg_points
FROM nba_final.default.clean_nba
GROUP BY team_abbreviation
ORDER BY avg_points DESC;
```

#### 2️ Points distribution by age group

```sql
SELECT age_group, AVG(pts) AS avg_points
FROM nba_final.default.clean_nba
GROUP BY age_group
ORDER BY avg_points DESC;
```

#### 3️ Assist rate by performance tier

```sql
SELECT performance_tier, AVG(ast) AS avg_assists
FROM nba_final.default.clean_nba
GROUP BY performance_tier
ORDER BY avg_assists DESC;
```

---

##  6. Dashboard (Lakeview)

Dashboard name: **NBA Players Performance Dashboard**

All tiles use the `clean_nba` dataset.

---

###  TILE 1 – Average Points by Team (Horizontal Bar)

* Datasource: `clean_nba`
* X-axis: `avg(pts)`
* Y-axis: `team_abbreviation`
* Title: **Average Points per Team**

---

###  TILE 2 – Player Performance Tier Distribution (Donut Chart)

* Datasource: `clean_nba`
* Category: `performance_tier`
* Values: `count(*)`
* Title: **Player Performance Tier Distribution**

---

###  TILE 3 – Average Assists by Age Group (Column Chart)

* Datasource: `clean_nba`
* X-axis: `age_group`
* Y-axis: `avg(ast)`
* Title: **Assist Performance Across Age Groups**

---

##  7. GLOBAL Dashboard Filters

All filters use:

```
nba_final.default.clean_nba
```

and apply to *all* dashboard tiles.

###  Filter 1 — Team

* Field: `team_abbreviation`
* Type: Dropdown
* Purpose: View KPIs for one or multiple teams

###  Filter 2 — Age Group

* Field: `age_group`
* Type: Dropdown
* Purpose: Compare young vs veteran players

###  Filter 3 — Performance Tier

* Field: `performance_tier`
* Type: Dropdown
* Purpose: Compare Stars / Starters / Role Players

---

##  8. How to Run the Project

1. Import the notebooks into Databricks
2. Attach active cluster
3. Run:

   * `01_ingest_and_clean_nba.ipynb`
   * `02_analysis_notebook.ipynb`
   * `03_dashboard_notebook.ipynb`
4. Create Lakeview dashboard:

   * Add all tiles
   * Add global filters
   * Save dashboard

---

##  9. Repository Structure

```
nba-bigdata-final/
│
├── 01_ingest_and_clean_nba.ipynb
├── 02_analysis_notebook.ipynb
├── 03_dashboard_notebook.ipynb
├── sql_queries.sql
└── README.md
```

---

##  10. Conclusion

This project demonstrates how Big Data technologies can analyze sports performance at scale:

* End-to-end ingestion → cleaning → modeling
* Feature engineering for performance tiers & age groups
* Insights via PySpark + SQL
* Professional dashboards with global filters
* Clear KPIs for coaches, scouts, and analysts

The final dashboard provides meaningful insights into player performance, efficiency, and team strengths.

