-- Chocolates Sales SQL Project - Schema Definition
-- Author: Vamsikrishna Seeramsetty
-- Description: Table creation script for the Chocolates Sales Analysis project.

CREATE DATABASE IF NOT EXISTS chocolates_sales;
USE chocolates_sales;

-- =========================================================
-- Table: geo
-- =========================================================
CREATE TABLE geo (
    GeoID INT PRIMARY KEY AUTO_INCREMENT,
    Geo VARCHAR(100) NOT NULL,
    Region VARCHAR(100)
);

-- =========================================================
-- Table: products
-- =========================================================
CREATE TABLE products (
    PID INT PRIMARY KEY AUTO_INCREMENT,
    Product VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Cost_per_box DECIMAL(10,2)
);

-- =========================================================
-- Table: people
-- =========================================================
CREATE TABLE people (
    SPID INT PRIMARY KEY AUTO_INCREMENT,
    Salesperson VARCHAR(100) NOT NULL,
    Team VARCHAR(50)
);

-- =========================================================
-- Table: sales
-- =========================================================
CREATE TABLE sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT,
    SaleDate DATE NOT NULL,
    SPID INT,
    PID INT,
    GeoID INT,
    Amount DECIMAL(12,2),
    Boxes INT,
    Customers INT,
    FOREIGN KEY (SPID) REFERENCES people(SPID),
    FOREIGN KEY (PID) REFERENCES products(PID),
    FOREIGN KEY (GeoID) REFERENCES geo(GeoID)
);

-- =========================================================
-- Indexes for performance optimization
-- =========================================================
CREATE INDEX idx_sales_saledate ON sales(SaleDate);
CREATE INDEX idx_sales_amount ON sales(Amount);
CREATE INDEX idx_sales_geo ON sales(GeoID);
CREATE INDEX idx_sales_spid ON sales(SPID);

-- =========================================================
-- Sample Data Loading Instructions (Optional)
-- =========================================================
-- LOAD DATA INFILE '/path/to/geo.csv'
-- INTO TABLE geo
-- FIELDS TERMINATED BY ','
-- LINES TERMINATED BY '\n'
-- IGNORE 1 LINES
-- (Geo, Region);

-- Repeat similar LOAD DATA commands for products, people, and sales tables.
-- Ensure that CSV headers match the table column names.

-- =========================================================
-- Notes
-- =========================================================
-- 1. All queries from Chocolates-DA_SQL_Project_Q1-Q4.sql depend on this schema.
-- 2. Adjust AUTO_INCREMENT to match your dataset if importing from external files.
-- 3. All tables follow relational integrity with foreign key constraints.
-- 4. Designed for MySQL 8+, compatible with PostgreSQL with minor syntax changes.
