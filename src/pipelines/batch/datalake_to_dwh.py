import src.transformation as transform
import src.extract as extract

from pyspark.sql import SparkSession

# Intialize SparkSession
spark = SparkSession.builder.appName("source_to_datalake").getOrCreate()

def ETL_datalake_to_dwh():
    dim_dict = {}
    fact_dic = {}

    # dim_date & dim_hour
    # dim_date = transform.create_dim_date(spark, "2022-01-01", "2030-12-31")
    # dim_hour = transform.create_dim_hour(spark)
    # dim_dict["dim_date"] = dim_date
    # dim_dict["dim_hour"] = dim_hour

    datalake = extract.MinioExtractor(spark, "datalake")
    # dim_organization
    df_organization = datalake.extract("Organizations")
    dim_organization = transform.create_dim_organization(df_organization)
    dim_dict["dim_organization"] = dim_organization
    
    # dim_store
    df_store = datalake.extract("Stores")
    dim_store = transform.create_dim_store(df_store)
    dim_dict["dim_store"] = dim_store

    # dim_region
    df_region = datalake.extract("Regions")
    dim_region = transform.create_dim_region(df_region)
    dim_dict["dim_region"] = dim_region

    # dim_concept
    df_concept = datalake.extract("Concepts")
    dim_concept = transform.create_dim_concept(df_concept)
    dim_dict["dim_concept"] = dim_concept

    # # dim_menu_item
    # df_menu_item = datalake.extract("MenuItems")
    # dim_menu_item = transform.create_dim_menu_item(df_menu_item)
    # dim_dict["dim_menu_item"] = dim_menu_item

    # fact_invoice
    df_invoice = datalake.extract("Invoices")
    fact_invoice = transform.create_fact_invoice(df_invoice, dim_dict)
    fact_dic["fact_invoice"] = fact_invoice

if __name__ == "__main__":
    ETL_datalake_to_dwh()
