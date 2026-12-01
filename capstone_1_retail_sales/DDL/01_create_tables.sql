CREATE TABLE stg_sales_data (
    transaction_id INT, customer_id INT, store_id INT, product_id INT, sale_date DATE, quantity INT, total_amount NUMERIC(10,2)
);

CREATE TABLE dim_customer (
    customer_sk SERIAL PRIMARY KEY, customer_id INT, first_name VARCHAR(50), last_name VARCHAR(50), city VARCHAR(50), effective_start_date DATE, effective_end_date DATE, is_current BOOLEAN
);

CREATE TABLE dim_store (
    store_sk SERIAL PRIMARY KEY, store_id INT, store_name VARCHAR(100), location VARCHAR(50)
);

CREATE TABLE dim_product (
    product_sk SERIAL PRIMARY KEY, product_id INT, product_name VARCHAR(100), category VARCHAR(50), unit_price NUMERIC(10,2)
);

CREATE TABLE fact_sales (
    sales_sk SERIAL PRIMARY KEY, transaction_id INT, customer_sk INT, store_sk INT, product_sk INT, sale_date DATE, quantity INT, total_amount NUMERIC(10,2)
);