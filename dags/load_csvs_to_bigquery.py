
from datetime import datetime, timedelta
from airflow import DAG
from airflow.providers.google.cloud.transfers.local_to_drive import (
    LocalFilesystemToBigQueryOperator,
)

# Bigquery
GCP_PROJECT_ID = "eat-n-go-raw"
BQ_DATASET = "nairobi_raw"

# local project path
AIRFLOW_HOME =  "/Users/orion/airflow_local"

default_args = {
    "owner": "airflow",
    "depends_on_past": False,
    "email_on_failure": False,
    "email_on_retry": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="load_csvs_to_bigquery",
    default_args=default_args,
    description="Upload eat_n_go dataset CSVs to BigQuery",
    schedule_interval=None,
    start_date=datetime(2026, 1, 1),
    catchup=False,
    tags=["bigquery", "ingestion", "eat_n_go"],
) as dag:

    # Dynamically handle all 6 tables from your data folder
    tables_to_load = [
        "customers",
        "orders",
        "stores",
        "products",
        "deliveries",
        "order_items",
    ]

    for table_name in tables_to_load:
        upload_task = LocalFilesystemToBigQueryOperator(
            task_id=f"load_{table_name}_to_bq",
            path_to_local_file=f"{AIRFLOW_HOME}/data/{table_name}.csv",
            destination_project_dataset_table=f"{GCP_PROJECT_ID}.{BQ_DATASET}.{table_name}",
            source_format="CSV",
            skip_leading_rows=1,  # Skips header row to avoid duplicate string values
            autodetect=True,      # Automatically detects column names and data types
            write_disposition="WRITE_TRUNCATE",  # Overwrites destination table on re-run
            gcp_conn_id="google_cloud_default",
        )