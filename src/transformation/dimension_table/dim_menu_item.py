from pyspark.sql.dataframe import DataFrame
from ..utils import *
from ..mappings import *


def create_dim_menu_item(df: DataFrame):
    # 1. Select usable columns
    usable_cols = ["Id", "OrganizationId", "Name", "Status"]
    df = select_usable_columns(df, usable_cols) 

    # 2. Add surrogate key
    df = add_surrogate_key(df, "MenuItemKey")

    # 3. Apply mappings for readable values
    df = map_values(df, "Status", STATUS_MAP)

    # 4. Final column ordering
    ordered_cols = ["MenuItemKey", "Id", "OrganizationId", "Name", "Status"]
    df = order_columns(df, ordered_cols)

    return df