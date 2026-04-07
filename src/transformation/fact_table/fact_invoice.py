from pyspark.sql.dataframe import DataFrame
from ..utils import *
from ..mappings import *


def add_surrogate_key(df: DataFrame, dim_dict: dict):
    # Add key dim_date
    df = add_dim_date_key(df, "InvoiceDate", "InvoiceDateKey")
    
    # Add key dim_hour
    df = add_dim_hour_key(df, "InvoiceDate", "InvoiceHourKey")

    # Add org key
    dim_org = dim_dict["dim_organization"]
    dim_org = dim_org.select("Id", "OrganizationKey")
    dim_org = dim_org.withColumnRenamed("Id", "OrganizationId")
    df = df.join(dim_org, on="OrganizationId", how="left")

    # Add store key
    dim_store = dim_dict["dim_store"]
    dim_store = dim_store.select("Id", "StoreKey", "RegionId", "ConceptId")
    dim_store = dim_store.withColumnRenamed("Id", "StoreId")
    df = df.join(dim_store, on="StoreId", how="left")

    # Add concept key
    dim_concept = dim_dict["dim_concept"]
    dim_concept = dim_concept.select("Id", "ConceptKey")
    dim_concept = dim_concept.withColumnRenamed("Id", "ConceptId")
    df = df.join(dim_concept, on="ConceptId", how="left")

    # Add region key
    dim_region = dim_dict["dim_region"]
    dim_region = dim_region.select("Id", "RegionKey")
    dim_region = dim_region.withColumnRenamed("Id", "RegionId")
    df = df.join(dim_region, on="RegionId", how="left")

    # Drop useless column
    print(df.count())

    return df

def create_fact_invoice(df: DataFrame, dim_dict: dict):
    # 1. Select usable columns
    usable_cols = [
        "Id", "InvoiceDate", "InvoiceNumber", 
        "OrganizationId", "StoreId", "InvoiceStatusId", "PaymentMethodId",
        "PriceAmount", "DiscountAmount", "ServiceCharge", "TaxAmount", "TotalAmount",
        "IsGuest", "VoidDate"
    ]

    df = select_usable_columns(df, usable_cols)

    # 2. Apply mappings for readable values
    df = map_values(df, "InvoiceStatusId", INVOICE_STATUS_MAP)
    df = map_values(df, "PaymentMethodId", PAYMENT_METHOD_MAP)
    df = map_values(df, "IsGuest", IS_GUEST_MAP)

    # 3. Rename columns
    rename_map = {
        "Id": "InvoiceId",
        "InvoiceStatusId": "InvoiceStatus",
        "PaymentMethodId": "PaymentMethod",
        "PriceAmount": "GrossAmount",
        "TotalAmount": "NetRevenue"
    }
    df = rename_columns(df, rename_map)
    
    # 4. Add surrogate key to join with dim
    df = add_surrogate_key(df, dim_dict)


    # 5. Final column ordering
    ordered_cols = [
        "InvoiceId", "InvoiceDate", "InvoiceNumber", "OrganizationKey", "StoreKey", 
        "ConceptKey", "RegionKey",
        "InvoiceStatus", "PaymentMethod", "GrossAmount", "DiscountAmount", 
        "ServiceCharge", "TaxAmount", "NetRevenue", "IsGuest", "VoidDate"
    ]
    df = order_columns(df, ordered_cols)

    return df
