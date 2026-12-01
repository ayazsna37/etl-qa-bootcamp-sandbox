INSERT INTO stg_sales_data VALUES
(1001, 10, 1, 201, '2026-11-28', 2, 40.00),
(1002, 11, 2, 202, '2026-11-28', 1, 1500.00),
(1003, 12, 1, 203, '2026-11-28', 5, 25.00),
(1004, 13, 3, 201, '2026-11-28', 1, 20.00),
(1005, 14, 1, 202, '2026-11-28', 2, 3000.00);

INSERT INTO dim_customer (customer_id, first_name, last_name, city, effective_start_date, effective_end_date, is_current) VALUES
(10, 'Alice', 'Smith', 'New York', '2026-01-01', '9999-12-31', TRUE),
(11, 'Bob', 'Jones', 'Boston', '2026-01-01', '9999-12-31', TRUE),
(12, 'Charlie', 'Brown', 'Chicago', '2026-01-01', '9999-12-31', TRUE);

INSERT INTO dim_store (store_id, store_name, location) VALUES
(1, 'NY Flagship', 'New York'), (2, 'Boston Hub', 'Boston'), (3, 'Chicago Central', 'Chicago');

INSERT INTO dim_product (product_id, product_name, category, unit_price) VALUES
(201, 'Wireless Mouse', 'Electronics', 20.00), (202, 'Laptop', 'Electronics', 1500.00), (203, 'Notebook', 'Stationery', 5.00);

INSERT INTO fact_sales (transaction_id, customer_sk, store_sk, product_sk, sale_date, quantity, total_amount) VALUES
(1001, 1, 1, 1, '2026-11-28', 2, 40.00),
(1001, 1, 1, 1, '2026-11-28', 2, 40.00), 
(1002, 2, 2, 2, '2026-11-28', 1, 1500.00),
(1003, 3, 1, 3, '2026-11-28', 5, 25.00),
(1004, NULL, 3, 1, '2026-11-28', 1, 20.00);