from pyspark.sql.functions import *
from pyspark.sql import DataFrame
from ..base_extractor import BaseExtractor

class MysqlExtractor(BaseExtractor):
    def __init__(self, spark, source):
        super().__init__(spark, source)

    def extract(self, table_name: str):
        server_host = "192.168.2.151"
        port = "3306"

        url = f"jdbc:mysql://{server_host}:{port}/{self.source}"
        connection_properties = {
            "user": "dcorp",
            "password": "Dcorp@2025",
            "driver": "com.mysql.cj.jdbc.Driver"
        }

        return self.spark.read.jdbc(url=url, table=table_name, properties=connection_properties)

    # Case: 0001-01-01 00:00:00
    def sanitize_ancient_dates(self, df: DataFrame, date_columns: list):
        for col_name in date_columns:
            df = df.withColumn(col_name, 
                when(year(col(col_name)) < 1900, to_timestamp(lit("1900-01-01 00:00:00"), "yyyy-MM-dd HH:mm:ss"))
                .otherwise(col(col_name))
            )
        return df
        