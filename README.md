# playground-airflow-postgresql-dbt

Side project: a minimal analytics pipeline using Apache Airflow to orchestrate dbt models on PostgreSQL.

## Stack
- Airflow (scheduler + webserver)
- PostgreSQL (warehouse + Airflow metadata)
- dbt (seeds, models, tests)

## Workflow
1. Airflow runs `dbt seed` to load CSV seeds into the `raw` schema.
2. dbt builds staging views and a mart table in the `analytics` schema.
3. dbt tests validate keys and not-null constraints.
4. Airflow schedules the pipeline daily; you can also trigger it manually.

## Project layout
- `docker-compose.yml`: local services (Airflow + Postgres)
- `Dockerfile`: Airflow image with dbt installed
- `dags/dbt_pipeline.py`: Airflow DAG to run dbt
- `dbt/`: dbt project, profiles, seeds, and models

## Quickstart
Prereqs: Docker + Docker Compose

1) Build and initialize Airflow:
```bash
docker compose up airflow-init
```

2) Start services:
```bash
docker compose up
```

3) Open Airflow at `http://localhost:8080`  
Login: `airflow` / `airflow`

4) Trigger the `dbt_pipeline` DAG.

## dbt models
- `stg_customers` and `stg_orders`: clean staging views from seeds
- `fct_revenue_by_month`: monthly revenue by customer segment

## Useful commands
Run dbt directly in the Airflow container:
```bash
docker compose exec airflow-webserver dbt seed
docker compose exec airflow-webserver dbt run
docker compose exec airflow-webserver dbt test
```

Connect to the warehouse:
```bash
psql postgresql://warehouse:warehouse@localhost:5432/warehouse
```
