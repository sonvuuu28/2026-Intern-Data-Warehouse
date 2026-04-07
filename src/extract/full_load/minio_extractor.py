from ..base_extractor import BaseExtractor
from pyspark.sql import SparkSession

class MinioExtractor(BaseExtractor):
    def __init__(self, spark: SparkSession, source: str):
        super().__init__(spark, source)

    def extract(self, path: str):
        path = f"s3a://{self.source}/{path}"
        return self.spark.read.format("delta").load(path)