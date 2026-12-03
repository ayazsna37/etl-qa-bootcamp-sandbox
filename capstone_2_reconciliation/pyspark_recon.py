import os
import sys
from pyspark.sql import SparkSession
from pyspark.sql.functions import col, concat_ws, md5

os.environ["PYSPARK_PYTHON"] = sys.executable
os.environ["PYSPARK_DRIVER_PYTHON"] = sys.executable

print("Starting PySpark Data Reconciliation Tool...")

spark = SparkSession.builder \
    .appName("ETL_Data_Reconciliation") \
    .master("local[*]") \
    .config("spark.driver.host", "127.0.0.1") \
    .config("spark.driver.bindAddress", "127.0.0.1") \
    .getOrCreate()
spark.sparkContext.setLogLevel("ERROR")

source_df = spark.read.csv("source_customers.csv", header=True, inferSchema=True)
target_df = spark.read.csv("target_customers.csv", header=True, inferSchema=True)

print("\n--- 1. METADATA PROFILING ---")
print(f"Source Row Count: {source_df.count()}")
print(f"Target Row Count: {target_df.count()}")

# --- 2. ROW-LEVEL HASHING ---
compare_cols = ["name", "plan", "monthly_fee"]

source_hashed = source_df.withColumn(
    "row_hash", md5(concat_ws("|", *[col(c) for c in compare_cols]))
)

target_hashed = target_df.withColumn(
    "row_hash", md5(concat_ws("|", *[col(c) for c in compare_cols]))
)

# --- 3. SET OPERATIONS (ANTI-JOINS) ---
print("\n--- 3. RECONCILIATION RESULTS ---")

# A. Missing in Target
missing_in_target = source_hashed.join(target_hashed, on="customer_id", how="leftanti")
print("Defect Type 1: Missing in Target (Dropped records)")
missing_in_target.show(truncate=False)

# B. Extra in Target
extra_in_target = target_hashed.join(source_hashed, on="customer_id", how="leftanti")
print("Defect Type 2: Extra in Target (Orphaned/Ghost records)")
extra_in_target.show(truncate=False)

# C. Value Mismatch
mismatched_records = source_hashed.alias("src").join(
    target_hashed.alias("tgt"), 
    on="customer_id", 
    how="inner"
).filter(col("src.row_hash") != col("tgt.row_hash")) \
.select(
    col("customer_id"),
    col("src.name"),
    col("src.monthly_fee").alias("expected_fee"),
    col("tgt.monthly_fee").alias("actual_fee")
)

print("Defect Type 3: Value Mismatch (Transformation or Load error)")
mismatched_records.show(truncate=False)

# --- 4. GENERATING AUTOMATED REPORTS ---
print("\n--- 4. GENERATING AUTOMATED REPORTS ---")
print("Writing defect reports to CSV...")

os.makedirs("output_reports", exist_ok=True)
missing_in_target.toPandas().to_csv("output_reports/missing_records.csv", index=False)
extra_in_target.toPandas().to_csv("output_reports/extra_records.csv", index=False)
mismatched_records.toPandas().to_csv("output_reports/mismatches.csv", index=False)

print("SUCCESS: Reports generated in the 'output_reports' directory!")

spark.stop()
