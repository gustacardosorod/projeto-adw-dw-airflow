from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime
import time

def extrair_simulado():
    print("Extraindo dados do AdventureWorks")
    time.sleep(2)

def transformar_simulado():
    print("Transformando dados")
    time.sleep(2)

def carregar_simulado():
    print("Carregando no Data Warehouse")
    time.sleep(2)

default_args = {
    "owner": "gustavo",
    "start_date": datetime(2024, 1, 1)
}

with DAG(
    dag_id="etl_adventureworks",
    default_args=default_args,
    schedule_interval="@daily",
    catchup=False
) as dag:

    extracao = PythonOperator(
        task_id="extracao",
        python_callable=extrair_simulado
    )

    transformacao = PythonOperator(
        task_id="transformacao",
        python_callable=transformar_simulado
    )

    carga = PythonOperator(
        task_id="carga",
        python_callable=carregar_simulado
    )

    extracao >> transformacao >> carga
