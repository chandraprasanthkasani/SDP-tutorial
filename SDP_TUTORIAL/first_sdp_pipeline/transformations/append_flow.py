from pyspark import pipelines as dp
from pyspark.sql.functions import *

#creating the empty materialized view
dp.create_streaming_table('total_sales')

#appending the north sales to the total_sales
@dp.append_flow(target = 'total_sales')
def north_sales():
    return spark.readStream.table('default.sales_north')

#appending the south sales to the total_sales
@dp.append_flow(target = 'total_sales')
def south_sales():
   return spark.readStream.table('default.sales_south')