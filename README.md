# 🏗️ Data Warehouse and Analytics Project

A hands-on **Data Engineering project** focused on building a modern SQL-based Data Warehouse by integrating data from CRM and ERP source systems.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold)** to ingest, clean, transform, and organize raw data into a structured analytical model.

## 📌 Project Overview

The objective of this project is to develop a Data Warehouse that consolidates sales-related information from two different source systems (CRM and ERP), making the data consistent, accessible, and ready for analytical reporting.

Through this project, I explored fundamental Data Engineering concepts and practical SQL development, including data ingestion, data transformation, data quality, and dimensional modeling.

## 🏛️ Data Architecture

The project follows the Medallion Architecture, consisting of three layers:
![Data Architecture](documents/DataWereHouse_Layers.png)
- 🥉 **Bronze Layer:** Stores raw data loaded directly from CSV files, preserving the original source structure.
- 🥈 **Silver Layer:** Cleans, standardizes, and transforms raw data to improve consistency and quality.
- 🥇 **Gold Layer:** Organizes transformed data into business-ready tables using a Star Schema for analytical queries and reporting.

## 📂 Data Sources

The project integrates six CSV files from two source systems:

- 🔹 **CRM:** Customer information, product information, and sales details.
- 🔹 **ERP:** Additional customer information, location data, and product category information.

## 🛠️ Technologies & Tools

- 🗄️ **Database:** Microsoft SQL Server
- 💻 **SQL Development:** SQL Server Management Studio (SSMS)
- 📊 **Data Modeling:** Draw.io
- 🔧 **Version Control:** Git & GitHub
- 📄 **Data Sources:** CSV files

## ⚙️ Project Workflow

1. 🏗️ **Database Setup:** Create the Data Warehouse database and organize database schemas.
2. 📥 **Data Ingestion:** Load raw CSV files into the Bronze layer.
3. 🧹 **Data Cleaning:** Handle missing values, duplicates, inconsistent formats, and data quality issues in the Silver layer.
4. 🔗 **Data Integration:** Combine and reconcile information from CRM and ERP systems.
5. ⭐ **Dimensional Modeling:** Build fact and dimension tables in the Gold layer.
6. 📈 **Data Analysis:** Write SQL queries to explore consolidated sales data and answer business questions.

## ⭐ Data Modeling

The Gold layer follows a **Star Schema** design, separating business measurements from descriptive attributes.

The model includes:

- 📊 **Fact Tables:** Transactional sales information and business metrics.
- 📅 **Dimension Tables:** Customer, product, date, and other descriptive attributes.

## 📁 Repository Structure

```text
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── docs/
│
├── sql/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/
│
└── README.md
```

## 🎯 Key Learning Outcomes

Through this project, I practiced:

- 🏛️ Understanding Data Warehouse architecture and ETL workflows.
- 🔄 Implementing the Bronze, Silver, and Gold layers.
- 💻 Writing SQL scripts, stored procedures, and transformations.
- 🧪 Identifying and handling data quality issues.
- 🔗 Integrating data from multiple source systems.
- ⭐ Designing fact and dimension tables.
- 📊 Applying Star Schema modeling for analytical workloads.

## 🚀 Project Status

✅ Completed as a hands-on learning project, with opportunities for further improvements and extensions.

## 🙏 Acknowledgments

This project was completed as part of my Data Engineering learning journey, using the educational materials and guidance from the original Data Warehouse and Analytics Project.
