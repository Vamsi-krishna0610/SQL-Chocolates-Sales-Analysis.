# Chocolates Sales SQL Analytics Project 🍫

## Overview

This repository contains a set of **SQL queries** used to explore and analyze a fictional **chocolates sales dataset**.  
The goal of the project is to answer common business questions such as:

- Which geographies generate the most revenue?
- Which products sell the most boxes and bring in the most revenue?
- How do specific sales teams and salespeople perform?
- How do shipments behave under certain constraints (e.g., small orders, specific dates, or regions)?
- Which salespeople and products consistently perform above average?

All analysis is done using **pure SQL**, focusing on joins, aggregations, filtering, and subqueries.
The scripts are organized by theme (filters, joins, aggregations, and advanced subqueries).

## Dataset & Tables

The project assumes four core tables:

- **sales**
  - `SaleID` (optional, not always used in queries)
  - `SaleDate`
  - `SPID` (Salesperson ID, FK to `people.SPID`)
  - `PID` (Product ID, FK to `products.PID`)
  - `GeoID` (Geography ID, FK to `geo.GeoID`)
  - `Amount` (Total sale value)
  - `Boxes` (Number of boxes sold)
  - `Customers` (Number of customers in the shipment, when available)

- **people**
  - `SPID` (Primary Key)
  - `Salesperson`
  - `Team`

- **products**
  - `PID` (Primary Key)
  - `Product`
  - `Category`
  - `Cost_per_box`

- **geo**
  - `GeoID` (Primary Key)
  - `Geo`
  - `Region`

> Note: Column names follow the conventions used in the SQL files and can be easily adapted if your schema differs.

## Repository Structure

- `Chocolates-DA_SQL_Project_Q1.sql`  
  Core filtering and business questions around shipments and time-based logic, such as:  
  - Shipments with **Amount > 2000** and **Boxes < 100**  
  - Shipments under **100 customers and 100 boxes**, including those on **Wednesday**  
  - Comparing boxes sold between **Milk Bars** and **Eclairs**, including within specific date ranges  
  - Identifying salespersons with shipments in the **first 7 days of January 2022**  

- `Chocolates-DA_SQL_Project_Q2.sql`  
  Descriptive analytics and multi-table joins, including:  
  - **Total income**, **average amount**, and **total boxes** per geography (`geo`)  
  - Multi-table joins across **sales, people, products, geo** with filters on amount and team  
  - **Top 10 selling products by revenue**

- `Chocolates-DA_SQL_Project_Q3.sql`  
  Join-focused queries, including:  
  - Basic joins between **sales** and **people**  
  - Joins to bring in **product** details  
  - Multi-table joins to show **salesperson**, **team**, and **product** for each sale  
  - Filtered views such as **Delish team** sales over 1000 and shipments to **India** and **New Zealand**

- `Chocolates-DA_SQL_Project_Q4.sql`  
  Advanced **subquery-based** analytics, for example:  
  - Sales where `Amount` is greater than the **average Amount of all sales**  
  - Products where `Cost_per_box` is above the **average cost of all products**  
  - Sales where `Boxes` is greater than the **average boxes sold within the same GeoID**  
  - Salespeople whose **total sales amount** is above the **overall average total sales per salesperson**  
  - Salespeople who **sold more boxes than the average boxes sold per salesperson**

## Key Metrics & Questions

The SQL files help compute and explore metrics such as:

- **Revenue & Volume Metrics**
  - Total revenue and total boxes by **geography**
  - Average sale amount by **geography / region**
  - Revenue contribution and ranking of **top products**

- **Product Performance**
  - Comparison of boxes sold between **Milk Bars** vs **Eclairs**
  - Product performance over specific **date ranges** (e.g., first 7 days of a month)

- **Salesperson & Team Performance**
  - Number of shipments per salesperson in specific periods
  - Salespersons whose performance is **above overall average**
  - Team-based views like **Delish** team high-value shipments

- **Customer & Shipment Behavior**
  - Shipments with low customer/box counts
  - Identifying shipments that occurred on **specific weekdays** (e.g., Wednesday)
  - Small but high-value shipments (e.g. `Amount > 2000` and `Boxes < 100`)

- **Advanced Insights Using Subqueries**
  - Above-average **sales**, **products**, and **salesperson performance**
  - Geo-specific performance relative to average behavior in each region

## How to Run

1. **Set up a database**  
   - Preferably **MySQL 8+** or a compatible SQL engine.  
   - Create a database, e.g.:  
     ```sql
     CREATE DATABASE chocolates_sales;
     USE chocolates_sales;
     ```

2. **Create and load tables**  
   - Create the `sales`, `people`, `products`, and `geo` tables according to your schema.  
   - Load your CSV or sample data into each table.

3. **Execute the SQL scripts**  
   - Run each script in order, or open them and copy/paste individual queries for exploration:  
     - `Chocolates-DA_SQL_Project_Q1.sql`  
     - `Chocolates-DA_SQL_Project_Q2.sql`  
     - `Chocolates-DA_SQL_Project_Q3.sql`  
     - `Chocolates-DA_SQL_Project_Q4.sql`  

4. **Adapt & Extend**  
   - Modify filters (dates, products, teams, geos) to match your specific business questions.  
   - Use the queries as templates to build dashboards in tools like **Power BI**, **Tableau**, or **Excel**.

## Tech Stack

- **Language**: SQL  
- **Database**: MySQL (recommended) or any SQL-compliant RDBMS with minor syntax adjustments  
- **Data Domain**: Retail / FMCG – Chocolates sales analytics  

## How This Can Be Used

- As a **learning project** for practicing SQL joins, aggregations, and subqueries  
- As a base for a **data-analytics portfolio project** on GitHub  
- As backend logic for building **dashboards** that monitor sales performance across products, sales teams, and regions

## Next Steps / Possible Enhancements

- Add **DDL scripts** for creating tables with constraints and indexes  
- Include **sample CSV files** for each table  
- Build **views** or **stored procedures** for key KPIs  
- Integrate with a BI tool and include **dashboard screenshots** in this README

---

If you are using this project for your portfolio, make sure to:
- Add a short **Project Summary** at the top of the README describing your role.  
- Link to any **dashboards or notebooks** that consume the results of these SQL queries.
