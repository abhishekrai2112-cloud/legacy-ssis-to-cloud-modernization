# Legacy SSIS / SQL Server to Cloud Modernization Accelerator
### Metadata-Driven Azure Data Factory + Databricks PySpark Migration Framework

![Azure Data Factory](https://img.shields.io/badge/Azure%20Data%20Factory-Metadata%20Driven-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-PySpark%20%7C%20Delta-FF3621?style=flat-square&logo=databricks&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL%20%7C%20SSIS-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=flat-square&logo=python&logoColor=white)

---

## 📌 Overview
Enterprises running mission-critical **SQL Server + SSIS + SSAS** warehouses often struggle when migrating to Azure/Databricks. Rewriting hundreds of SSIS packages manually is slow, risky, and expensive.

This repository provides a **repeatable, metadata-driven modernization blueprint** to migrate legacy ETL workloads into **Azure Data Factory (ADF)** and **Databricks PySpark** with automated Data Quality gates and FinOps optimization.

---

## 🎯 The Problem With Manual SSIS Migration
- Hardcoded connection strings and package logic across 100+ SSIS `.dtsx` files.
- Complex T-SQL stored procedures with cursors, temp tables, and business rules.
- No automated data reconciliation between legacy SQL Server and cloud Delta tables.
- Full loads instead of incremental watermarks, increasing cloud compute cost.

---

## 🏗️ Modernization Framework Flow
```text
Legacy SQL Server / SSIS (.dtsx)
        │
        ▼
[Step 1: Inventory & Classification]  → Simple Copy | T-SQL Proc | Complex Transformation
        │
        ▼
[Step 2: Metadata-Driven ADF Config]  → config/ingestion_metadata.json
        │
        ├──► Watermark-based Incremental Load → ADLS Gen2 / Bronze Delta
        │
        ▼
[Step 3: PySpark Conversion Patterns] → Silver Cleansing + Quarantine + SCD
        │
        ▼
[Step 4: Data Quality & Reconciliation] → Row count, Checksum, Null/Duplicate gates
        │
        ▼
[Step 5: FinOps Optimization]         → Partitioning, Delta OPTIMIZE, cluster auto-stop
