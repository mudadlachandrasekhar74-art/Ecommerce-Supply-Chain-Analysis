# SQL Project: E-commerce Supply Chain & Inventory Analysis

This project performs a comprehensive data analysis on an e-commerce supply chain dataset using **PostgreSQL**. It explores inventory management, supplier performance, warehouse utilization, and shipping efficiency.

## 📊 Project Overview

The goal is to provide actionable business insights such as identifying out-of-stock items, ranking top-performing suppliers, and calculating shipping carrier reliability.

### Key Questions Answered:
1. Which products are out of stock or below reorder levels?
2. Which suppliers provide the best delivery speed (Order to Shipment)?
3. What is the current utilization of our warehouses?
4. Which products are "slow-moving" (no sales in 30 days)?
5. Which shipping carriers are the fastest?

## 📂 Folder Structure

- `dataset/`: Contains CSV files for Suppliers, Products, Orders, Warehouses, etc.
- `schema_setup.sql`: Commands to create the PostgreSQL tables and import data.
- `analysis.sql`: 8 business-critical SQL queries ranging from basic to advanced.
- `schema_diagram.png`: Visual representation of the database structure.

## ⚙️ Installation & Setup

To run this project:
1. **Create a Database**: Open pgAdmin or psql and create a new database (e.g., `ecommerce_db`).
2. **Setup Schema**: Run the contents of `schema_setup.sql`.
3. **Import Data**: 
   - Open `schema_setup.sql` and find the `COPY` commands at the bottom.
   - Update the file paths to point to the `dataset/` folder on your machine.
   - Run the updated `COPY` commands.
4. **Analyze**: Open `analysis.sql` and run any query to extract insights!

## 🖼️ Schema Diagram

![Schema Diagram](schema_diagram.png)

## 🏆 Business Insights

- **Inventory Control**: Identified 4 products that need immediate restocking based on reorder thresholds.
- **Logistics**: FedEx currently has the lowest average delivery time (2 days).
- **Efficiency**: Warehouses are currently at ~25% capacity, suggesting room for inventory growth without new infrastructure.
