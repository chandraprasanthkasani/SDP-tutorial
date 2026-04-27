
from pyspark import pipelines as dp
from pyspark.sql.functions import *

# streming tables
@dp.table(name = 'src_sales_stream')
def src_sales_stream():
    df = spark.read.table('default.sales')
    df = df.withColumn('date',to_date(col('date'),'MM-dd-yyyy'))
    return df

# streaming tables (referring to another streaming table)
@dp.table(name = 'enr_sales_stream')
def enr_sales_stream():
    df = spark.read.table('src_sales_stream')
    df = df.withColumn('revenue',col('revenue')*1.05)
    return df

#materialized views (referring to another materialized view)
@dp.materialized_view(name = 'cur_sales_stream')
def cur_sales_stream():
    df = spark.read.table('enr_sales_stream')
    df = df.groupBy('date').agg(sum('revenue').alias('total_revenue'))
    return df
