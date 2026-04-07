from pyspark.sql.functions import *


def create_dim_date(spark, start_date, end_date):
    df = spark.createDataFrame([(start_date, end_date)], ["from","to"]).select(explode(sequence(to_date(col("from")), to_date(col("to")))).alias("Date"))
    df = df.withColumns({
        "DateKey": date_format(col("Date"),"yyyyMMdd").cast("int"), # Cast về int để tối ưu query
        "FullDateDescription": date_format(col("Date"), "MMMM d, yyyy"),
        "DayNameOfWeek": date_format(col("Date"),"EE"),
        "DayOfMonth": dayofmonth(col("Date")),
        "DayOfWeek": dayofweek(col("Date")),
        "DayOfYear": dayofyear(col("Date")),
        "MonthName": date_format(col("Date"),"MMMM"),
        "Month": month(col("Date")),
        "Quarter": quarter(col("Date")),
        "Year": year(col("Date")),
        "WeekStartDate": 
            when(dayofweek(col("Date")) == 1, date_sub(col("Date"), 6))
            .otherwise(date_sub(col("Date"), dayofweek(col("Date")) -2)),
        "WeekEndDate": 
            when(dayofweek(col("Date")) == 1, col("Date"))
            .otherwise(date_add(col("Date"), 7 - dayofweek(col("Date")) + 1)),
        "WeekOfMonth": floor((dayofmonth(col("Date")) - 1) / 7) + 1,
        "WeekOfYear": floor((dayofyear(col("Date")) - 1) / 7) + 1,
        "IsWeekend": when(date_format(col("Date"),"EE").isin("Sat","Sun"), 1).otherwise(0)
        
    })

    return df.select(
        "DateKey", "Date", "FullDateDescription", "Year", "Quarter", 
        "Month", "MonthName", "WeekOfYear", "DayOfMonth", 
        "DayOfWeek", "DayNameOfWeek", "IsWeekend", "WeekStartDate", "WeekEndDate"
    )


def create_dim_hour(spark):
    df = spark.range(0, 24).withColumnRenamed("id", "Hour")
    
    df = df.withColumns({
        "HourKey": col("Hour").cast("int"),
        "Hour12": when(col("Hour") % 12 == 0, 12).otherwise(col("Hour") % 12),
        "AmPm": when(col("Hour") < 12, "AM").otherwise("PM"),
        "HourLabel": concat(
            date_format(make_timestamp(lit(1970), lit(1), lit(1), col("Hour"), lit(0), lit(0)), "HH:00"),
            lit(" - "),
            date_format(make_timestamp(lit(1970), lit(1), lit(1), col("Hour"), lit(0), lit(0)), "HH:59")
        )
    })
    
    return df.select("HourKey", "Hour12", "AmPm", "HourLabel")

