from abc import ABC, abstractmethod
from pyspark.sql import SparkSession

class BaseLoader(ABC):
    def __init__(self, spark: SparkSession, destination: str):
        self.spark = spark
        self.destination = destination

    @abstractmethod
    def load(self, df, target_name: str):
        pass