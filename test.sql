DO $$ BEGIN
IF (SELECT sum(revenue) FROM sales_detail) <> 61 THEN RAISE EXCEPTION 'Unexpected total revenue'; END IF;
IF (SELECT count(*) FROM fact_sales) <> 4 THEN RAISE EXCEPTION 'Unexpected sales count'; END IF;
IF (SELECT sum(revenue) FROM sales_detail WHERE date_key >= '2026-02-01') <> 11 THEN RAISE EXCEPTION 'Unexpected February revenue'; END IF;
END $$;
