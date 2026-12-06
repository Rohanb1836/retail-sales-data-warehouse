# Retail Sales Data Warehouse

A PostgreSQL star schema for retail sales. It includes customer, product and date dimensions, a sales fact table, sample data, and queries for monthly revenue, product performance and customer retention.

## Run

Create an empty PostgreSQL database, then run:

```bash
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f schema.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sample_data.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f metrics.sql
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f test.sql
```

The sample data is fictional. Schema creation and sample loading are intended for a fresh database and are not rerunnable migrations.

Revenue is quantity times unit price; refunds, tax and discounts are not modeled. Retention measures the fraction of customers active in the immediately prior month who also purchased in the current month. Months without sales are not generated in the report. The database does not include a production ingestion process or sensitive customer information.

The SQL was not run against PostgreSQL in the development environment because its server could not start. Run the checks above in your own PostgreSQL instance before relying on the results.
