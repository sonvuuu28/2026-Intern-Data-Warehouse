from pyspark.sql import SparkSession
from pyspark.sql.functions import *

spark = SparkSession.builder.appName("test-spark").getOrCreate()

df = spark.createDataFrame(
    [
        (1, "Alice", 25),
        (2, "Bob", 30),
        (3, "Charlie", 35),
    ],
    ["id", "name", "age"],
)

df.show()
