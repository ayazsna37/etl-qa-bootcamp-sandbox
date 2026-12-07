# ETL & Data Warehouse QA Portfolio

Welcome to my Data & ETL Quality Assurance repository! This portfolio showcases end-to-end data validation, SQL reconciliation, and Big Data testing pipelines built with **PostgreSQL, Advanced SQL, Python (pandas), and PySpark**.

---

## 📂 Featured Capstone Projects

### 1. [Retail Sales ETL Data Validation Suite](./capstone_1_retail_sales)
* **Tech Stack:** PostgreSQL, Advanced SQL (CTEs, Window Functions, `EXCEPT`, Anti-Joins), Star Schema Modeling, Microsoft Excel
* **Overview:** Built a multi-layer Data Warehouse (`Source` -> `Staging` -> `Star Schema Target` with Fact and Dimension tables) and injected realistic ETL defects.
* **Key Validations:** Automated SQL test suites covering all **6 Pillars of ETL Validation** (Row Count, Metadata, Transformation Logic, Nulls, Duplicates, and Referential Integrity), **SCD Type 2** historical tracking, and incremental load checks—summarized in an actionable Excel Defect Report.

### 2. [Python & PySpark Data Reconciliation Tool](./capstone_2_reconciliation)
* **Tech Stack:** Python 3.12, PySpark, pandas, PostgreSQL
* **Overview:** Built a scalable, distributed data reconciliation tool to validate large datasets without manual column-by-column `IF/OR` checks.
* **Key Validations:** Implemented **MD5 row-level hashing** (`md5` + `concat_ws`) to generate digital fingerprints for fast value-mismatch detection, alongside **Left Anti-Joins** to automatically isolate missing and extra records into structured CSV discrepancy reports (`missing_records.csv`, `extra_records.csv`, `mismatches.csv`).

---

## 🛠️ Core QA & Data Engineering Skills
* **Databases & Cloud DWH:** PostgreSQL, Snowflake, Dimensional Modeling (Star Schema), SCD Type 1 & 2
* **Big Data & Scripting:** PySpark, Python (`pandas`, `psycopg2`)
* **API & Functional QA:** Postman, RestAssured, JIRA, GitLab CI/CD, Power BI, Advanced Excel
