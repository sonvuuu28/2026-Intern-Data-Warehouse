from .base_loader import BaseLoader

class MinioLoader(BaseLoader):
    def __init__(self, spark, destination: str):
        super().__init__(spark, destination)

    def load(self, df, path: str):
        path = f"s3a://{self.destination}/{path}"
        df.write.format("delta").mode("overwrite").save(path)
