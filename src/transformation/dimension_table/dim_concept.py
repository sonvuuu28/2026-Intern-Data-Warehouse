from pyspark.sql.dataframe import DataFrame
from ..utils import *
from ..mappings import *


def create_dim_concept(df: DataFrame):
    # 1. Select usable columns
    usable_cols = ["Id", "Name", "OrganizationId", "Status"]
    df = select_usable_columns(df, usable_cols)

    # 2. Add surrogate key
    df = add_surrogate_key(df, "ConceptKey")

    # 3. Apply mappings for readable values
    df = map_values(df, "Status", STATUS_MAP)

    # 4. Final column ordering
    ordered_cols = ["ConceptKey", "Id", "Name", "OrganizationId", "Status"]
    df = order_columns(df, ordered_cols)

    return df