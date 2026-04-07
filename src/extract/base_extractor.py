from abc import ABC, abstractmethod
from pyspark.sql import SparkSession

class BaseExtractor(ABC):
    def __init__(self, spark: SparkSession, source: str):
        self.spark = spark
        self.source = source

    @abstractmethod
    def extract(self):
        pass