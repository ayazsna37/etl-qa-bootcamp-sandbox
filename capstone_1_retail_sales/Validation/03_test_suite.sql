-- 1. Duplicate Check
SELECT transaction_id, COUNT(*) FROM fact_sales GROUP BY transaction_id HAVING COUNT(*) > 1;

-- 2. Null Check
SELECT transaction_id FROM fact_sales WHERE customer_sk IS NULL;

-- 3. Missing Records Check
SELECT s.transaction_id FROM stg_sales_data s LEFT JOIN fact_sales f ON s.transaction_id = f.transaction_id WHERE f.transaction_id IS NULL;

-- 4. Orphan Check (RI)
SELECT f.transaction_id FROM fact_sales f LEFT JOIN dim_customer d ON f.customer_sk = d.customer_sk WHERE d.customer_id IS NULL;

-- 5. Transformation Math Check
SELECT t.transaction_id FROM fact_sales t JOIN dim_product dp ON t.product_sk = dp.product_sk WHERE t.total_amount != (dp.unit_price * t.quantity);