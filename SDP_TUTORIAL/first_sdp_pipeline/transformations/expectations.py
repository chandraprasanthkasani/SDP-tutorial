from pyspark import pipelines as dp
from pyspark.sql.functions import *

rules = {"rule1":"product_id is not null",
         "rule2":"updated_at is not null"}

@dp.table(name = 'products_tbl')
@dp.expect_all(rules)
def products_tbl():
    return spark.read.table('default.products')