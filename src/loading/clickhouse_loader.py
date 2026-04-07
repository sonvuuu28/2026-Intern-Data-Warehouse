from .base_loader import BaseLoader

class ClickHouseLoader(BaseLoader):
    def __init__(self, spark, destination: str):
        super().__init__(spark, destination)

    def load(self, df, path: str):
        pass