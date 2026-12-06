BEGIN;
CREATE TABLE dim_customer (customer_key integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, customer_code text UNIQUE NOT NULL, name text NOT NULL);
CREATE TABLE dim_product (product_key integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY, product_code text UNIQUE NOT NULL, name text NOT NULL, category text NOT NULL);
CREATE TABLE dim_date (date_key date PRIMARY KEY, year integer GENERATED ALWAYS AS (extract(year from date_key)::integer) STORED, month integer GENERATED ALWAYS AS (extract(month from date_key)::integer) STORED);
CREATE TABLE fact_sales (sale_id text PRIMARY KEY, customer_key integer NOT NULL REFERENCES dim_customer, product_key integer NOT NULL REFERENCES dim_product, date_key date NOT NULL REFERENCES dim_date, quantity integer NOT NULL CHECK (quantity > 0), unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0));
CREATE VIEW sales_detail AS SELECT f.sale_id, f.date_key, c.customer_code, c.name AS customer, p.product_code, p.name AS product, p.category, f.quantity, f.unit_price, f.quantity * f.unit_price AS revenue FROM fact_sales f JOIN dim_customer c USING(customer_key) JOIN dim_product p USING(product_key);
COMMIT;
