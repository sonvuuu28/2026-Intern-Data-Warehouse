from pyspark.sql.dataframe import DataFrame
from ..utils import *
from ..mappings import *


def create_dim_store(df: DataFrame):
    # 1. Select usable columns
    usable_cols = [
        "Id", "OrganizationId", "Name", "Status", "RegionId", 
        "ConceptId", "Phone", "Address", "Website", "OpenTime", 
        "CloseTime", "Latitude", "Longitude"
    ]
    
    # 2. Add surrogate key
    df = select_usable_columns(df, usable_cols)
    df = add_surrogate_key(df, "StoreKey")

    # 3. Apply mappings for readable values
    df = map_values(df, "Status", STATUS_MAP)

    # 4. Final column ordering
    ordered_columns = [
        "StoreKey", "Id", "OrganizationId", "Name", "Status", "RegionId", 
        "ConceptId", "Phone", "Address", "Website", "OpenTime", 
        "CloseTime", "Latitude", "Longitude"
    ]
    df = order_columns(df, ordered_columns)

    return df
