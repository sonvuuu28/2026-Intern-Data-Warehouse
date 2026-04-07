from src.extract import MysqlExtractor
from src.loading import MinioLoader

from pyspark.sql import SparkSession

# Intialize SparkSession
spark = SparkSession.builder.appName("source_to_datalake").getOrCreate()

## MYSQL
def ingest_SkyMasterData(source: str, target: str):
    mysql = MysqlExtractor(spark, source)
    minio = MinioLoader(spark, target)

    table_list_mysql = ["Organizations", "Regions", "Stores", "Concepts", "MenuItems"]

    for table in table_list_mysql:
        try:
            print(f"Read {source}-{table} (Mysql)")
            df = mysql.extract(table)

            print(f"Load {target}-{table} (MinIO)")
            minio.load(df, table)
        except Exception as e:
            print(f"Error {table}: {e}")

def ingest_SkyInvoiceDB(source: str, target: str):
    mysql = MysqlExtractor(spark, source)
    minio = MinioLoader(spark, target)

    table_list_mysql = ["Invoices", "InvoiceItems"]

    for table in table_list_mysql:
        try:
            print(f"Read {source}-{table} (Mysql)")
            df = mysql.extract(table)

            if table == "Invoices":
                df = mysql.sanitize_ancient_dates(df, ["InvoiceDate"])

            print(f"Load {target}-{table} (MinIO)")
            minio.load(df, table)
        except Exception as e:
            print(f"Error {table}: {e}")

def ingest_mysql_to_minio(): 
    ingest_SkyMasterData("SkyMasterDataDB", "datalake")
    ingest_SkyInvoiceDB("SkyInvoiceDB", "datalake")


if __name__ == "__main__":
    print("Ingesting Source to DataLake")
    ingest_mysql_to_minio()
    print("Done")
