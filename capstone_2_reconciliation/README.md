# PySpark Data Reconciliation & ETL QA Tool

## Overview
This project is an automated Data Quality Assurance tool built with **PySpark** and **Python**. It performs row-level and column-level data reconciliation between a Source system and a Target Data Warehouse to validate the integrity of ETL (Extract, Transform, Load) pipelines.

## Technical Stack
* **Language:** Python 3.12
* **Big Data Framework:** PySpark
* **Concepts Applied:** Distributed Data Processing, MD5 Row-Level Hashing, Set Operations (Left Anti-Joins, Inner Joins)

## ETL Validation Features
Instead of writing static SQL queries or manual loops, this script programmatically categorizes data discrepancies into three standard ETL defect buckets:
1. **Missing in Target (Dropped Records):** Uses PySpark Left Anti-Joins to isolate records that failed to extract or load.
2. **Extra in Target (Orphaned Records):** Reverses the Left Anti-Join to catch duplicate or ghost records in the data warehouse.
3. **Value Mismatches (Transformation Errors):** Concatenates all non-key columns and generates an `md5()` hash (a digital fingerprint) for each row. By comparing Source and Target hashes, it catches even a single decimal point transformation failure without writing 100+ column-level `IF/OR` statements.

## Output
The tool automatically outputs isolated defect records into structured CSV reports for the Data Engineering team to ingest and debug.