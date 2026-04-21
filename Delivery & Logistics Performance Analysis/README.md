# Delivery & Logistics Performance Analysis (SQL Project)

## Overview
This project analyzes delivery operations using SQL. It focuses on performance metrics such as delivery time, revenue, driver efficiency, and order trends.


## Objectives
- Track delivery performance
- Identify top drivers
- Analyze revenue trends
- Detect delays


##  Tools Used
- SQL (SQLite)


## Key Insights
- Calculated delivery success rate
- Measured average delivery time
- Identified high-performing drivers
- Analyzed revenue by city


## Files
- Schema.sql → database structure
- Data.sql → sample data
- Analysis.sql → business insight queries



## How to Run

```bash
sqlite3 Dsi_logistics.db
.read Schema.sql
.read Data.sql
.read Analysis.sql