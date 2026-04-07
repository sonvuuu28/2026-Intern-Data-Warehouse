from pyspark.sql.functions import *
from pyspark.sql.dataframe import DataFrame
from pyspark.sql.types import DateType, TimestampType

def select_usable_columns(df: DataFrame, columns: list):
    df = df.select(columns)
    return df


def add_surrogate_key(df: DataFrame, key_column_name: str):
    df = df.withColumn(key_column_name, monotonically_increasing_id())
    return df


def map_values(df: DataFrame, column_name: str, mapping: dict):
    # Convert dict to a list
    items = list(mapping.items())
    
    if not items:
        return df

    # Build a expression for mapping
    expr = None
    for key, value in items:
        if expr is None:
           expr = when(col(column_name) == key, value)
        else: 
           expr = expr.when(col(column_name) == key, value)
    
    df = df.withColumn(column_name, expr.otherwise("Unknown"))

    return df

# Rename multi columns
def rename_columns(df: DataFrame, mapping: dict):
    for key, value in mapping.items():
        df = df.withColumnRenamed(key, value)
    return df

def order_columns(df: DataFrame, columns: list):
    df = df.select(columns)
    return df


### Fact
def add_dim_date_key(df: DataFrame, date_column: str, key_column_name: str):
    df = df.withColumn(key_column_name, date_format(col(date_column).cast(DateType()),"yyyyMMdd").cast("int"))
    return df

def add_dim_hour_key(df: DataFrame, hour_column: str, key_column_name: str):
    df = df.withColumn(key_column_name, date_format(col(hour_column).cast(DateType()),"HH").cast("int"))
    return df