from pyspark.sql import SparkSession
from pyspark.sql.functions import *

spark = SparkSession.builder.appName("test-spark").getOrCreate()

# customers_df = spark.read.parquet("s3a://datalake/dev-mysql.testdb.customers/")
# customers_df = customers_df.select(
#     col("value.op"),
#     col("value.after.*"),
# )
# customers_df.show()


orders_df = spark.read.parquet("s3a://datalake/dev-mysql.testdb.orders/")
orders_df = orders_df.select(
    col("value.after.*"),
)

total_amount = orders_df.agg(
    sum("amount").alias("total_amount"),
    count("id").alias("order_id"),
)

total_amount.show()


