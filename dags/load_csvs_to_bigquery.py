from datetime import datetime, timedelta
from airflow import DAG
from airflow.providers.standard.operators.python import PythonOperator
from google.cloud import bigquery

# BigQuery settings
GCP_PROJECT_ID = "eat-n-go-raw"
BQ_DATASET = "nairobi_raw"
AIRFLOW_HOME = "/Users/orion/airflow_local"

default_args = {
    "owner": "airflow",
    "depends_on_past": False,
    "email_on_failure": False,
    "email_on_retry": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

def load_local_csv_to_bq(table_name: str):
    client = bigquery.Client.from_service_account_json(
        "/Users/orion/airflow_local/creds/testcred.json",
        project=GCP_PROJECT_ID,
    )
    table_id = f"{GCP_PROJECT_ID}.{BQ_DATASET}.{table_name}"
    file_path = f"{AIRFLOW_HOME}/data/{table_name}.csv"

    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,
        autodetect=True,
        write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE,
    )

    with open(file_path, "rb") as source_file:
        job = client.load_table_from_file(source_file, table_id, job_config=job_config)

    job.result()  # Waits for the load job to complete
    print(f"Loaded {job.output_rows} rows into {table_id}.")

with DAG(
    dag_id="load_csvs_to_bigquery",
    default_args=default_args,
    description="Upload eat_n_go dataset CSVs directly to BigQuery",
    schedule=None,  # Updated for Airflow 3 compatibility
    start_date=datetime(2026, 1, 1),
    catchup=False,
    tags=["bigquery", "ingestion", "eat_n_go"],
) as dag:

    tables_to_load = [
        "customers",
        "orders",
        "stores",
        "products",
        "deliveries",
        "order_items",
    ]

    for table in tables_to_load:
        PythonOperator(
            task_id=f"load_{table}_to_bq",
            python_callable=load_local_csv_to_bq,
            op_kwargs={"table_name": table},
        )