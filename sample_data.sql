BEGIN;
INSERT INTO dim_customer(customer_code,name) VALUES ('C1','Avery'),('C2','Jordan'),('C3','Taylor');
INSERT INTO dim_product(product_code,name,category) VALUES ('P1','Notebook','Supplies'),('P2','Headphones','Electronics'),('P3','Pen','Supplies');
INSERT INTO dim_date(date_key) VALUES ('2026-01-10'),('2026-01-20'),('2026-02-10'),('2026-02-11');
INSERT INTO fact_sales(sale_id,customer_key,product_key,date_key,quantity,unit_price) SELECT s.sale_id,c.customer_key,p.product_key,s.date_key::date,s.quantity,s.unit_price FROM (VALUES ('S1','C1','P1','2026-01-10',2,5.00::numeric),('S2','C2','P2','2026-01-20',1,40.00),('S3','C1','P3','2026-02-10',3,2.00),('S4','C3','P1','2026-02-11',1,5.00)) AS s(sale_id,customer_code,product_code,date_key,quantity,unit_price) JOIN dim_customer c USING(customer_code) JOIN dim_product p USING(product_code);
COMMIT;
