from pyspark import pipelines as dp
from pyspark.sql.functions import *

#create an empty streaming table
dp.create_streaming_table('products_scd2')

#create an empty streaming table
dp.create_streaming_table('products_scd1')

#streaming source
@dp.temporary_view
def products_source():
    return spark.readStream.table('default.products')

#scd type-2
dp.create_auto_cdc_flow(
  target = "products_scd2",
  source = "products_source",
  keys = ["product_id"],
  sequence_by = col("updated_at"),
  except_column_list = ["updated_at"],
  stored_as_scd_type = "2"
)

dp.create_auto_cdc_flow(
  target = "products_scd1",
  source = "products_source",
  keys = ["product_id"],
  sequence_by = col("updated_at"),
  except_column_list = ["updated_at"],
  stored_as_scd_type = "1"
)
