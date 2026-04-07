create database if not exists data_warehouse;

use data_warehouse;

-- Dimension tables
create table if not exists dim_date (
    DateKey Date,
    Date Date,
    FullDateDescription String,
    DayNameOfWeek LowCardinality(String),

    DayOfMonth Int8,
    DayOfWeek Int8,
    DayOfYear Int16,

    MonthName LowCardinality(String),
    Month Int8,

    QuarterName LowCardinality(String),
    Quarter Int8,

    Year Int16,

    WeekStartDate Date,
    WeekEndDate Date,
    
    WeekOfMonth Int8,
    WeekOfYear Int8,

    IsWeekend UInt8,
    IsHoliday UInt8
) ENGINE = MergeTree() 
ORDER BY DateKey;


create table if not exists dim_hour (
    HourKey Int8,
    Hour24 Int8,
    Hour12 LowCardinality(String),
    HourLabel LowCardinality(String),
) ENGINE = MergeTree()
ORDER BY HourKey;


create table if not exists dim_organization (
    OrgKey Int32,
    Id Int32,
    Status Int8,
    BusinessType Int8
    -- IsSupplier UInt8,
    -- IsClient UInt8,
    -- IsPartner UInt8,
    -- IsVirtual UInt8
) ENGINE = MergeTree()
ORDER BY OrgKey;


create table if not exists dim_store (
    StoreKey Int32,
    Id Int32,
    Name String,
    Status Int8,
    RegionId Int32,
    ConceptId Int32,
    Phone String,
    Address String,
    Website String,
    OpenTime String,
    CloseTime String,
    Latitude Float64,
    Longitude Float64,
    -- IsMainStore UInt8,
    -- MainStoreId Int32,
    -- HallPlanId Int32
) ENGINE = MergeTree()
ORDER BY StoreKey;


create table if not exists dim_menuItem (
    ItemKey Int32,
    Id Int32,
    OrganizationId Int32,
    Name String,
    Status Int8
    -- SaleObjectType Int8,
    -- TaxDishType Int8,
    -- MenuGroupId Int32,
    -- ModiSchemeId Int32,
    -- ComboSchemeId Int32,
    -- OpenPrices UInt8,
    -- ItemGroupId Int32,
) ENGINE = MergeTree()
ORDER BY ItemKey;


create table if not exists dim_concept (
    ConceptKey Int32,
    Id Int32,
    OrganizationId Int32,
    Name String,
    Status Int8
) ENGINE = MergeTree()
ORDER BY ConceptKey;


create table if not exists dim_region (
    RegionKey Int32,
    Id Int32,
    Name String,
    Status Int8,
    OrganizationId Int32,
) ENGINE = MergeTree()
ORDER BY RegionKey;


-- Fact tables
create table if not exists fact_sales (
    
)

 