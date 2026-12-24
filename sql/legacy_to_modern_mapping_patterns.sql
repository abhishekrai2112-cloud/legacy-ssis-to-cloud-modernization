
-- Legacy SSIS / T-SQL Patterns vs Modern Lakehouse Equivalent

-- 1. Legacy Incremental Load Pattern (SQL Server)
-- SELECT * FROM dbo.CustomerMaster WHERE updated_at > @LastWatermark;

-- Modern Equivalent (Databricks / Delta Lake PySpark filter or SQL view)
-- SELECT * FROM bronze.bronze_customers WHERE updated_at > :last_watermark;

-- 2. Legacy SCD Type 1 / Type 2 Stored Procedure Pattern
-- MERGE dbo.DimCustomer USING Staging_Customer ...
-- Modern Delta Lake MERGE is handled in Databricks PySpark notebook:
-- databricks/02_silver_scd2_pii_masking.py

-- 3. Reconciliation Query (Source vs Silver)
SELECT
    'CustomerMaster' AS table_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS distinct_pk,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_pk_rows
FROM bronze.bronze_customers;
