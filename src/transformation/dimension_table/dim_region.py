from pyspark.sql.dataframe import DataFrame
from ..utils import *
from ..mappings import *


def create_dim_region(df: DataFrame):
    # 1. Select usable columns
    usable_cols = ["Id", "Name", "OrganizationId", "Status"]
    
    # 2. Add surrogate key
    df = select_usable_columns(df, usable_cols)
    df = add_surrogate_key(df, "RegionKey")

    # 3. Apply mappings for readable values
    df = map_values(df, "Status", STATUS_MAP)

    # 4. Final column ordering
    ordered_columns = ["RegionKey", "Id", "Name", "OrganizationId", "Status"]
    df = order_columns(df, ordered_columns)

    return df
