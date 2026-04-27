-- Databricks notebook source
create table default.sales
(
  order_id int,
  product_id int,
  revenue float,
  date date,
  store_id int
);

insert into default.sales values
(1,1001,100.00,'2022-01-01',1),
(2,1002,200.00,'2022-01-02',2),
(3,1003,300.00,'2022-01-02',3),
(4,1004,400.00,'2022-01-03',4),
(5,1005,500.00,'2022-01-04',5);

-- COMMAND ----------

select * from default.sales;

-- COMMAND ----------

insert into default.sales values
(6,1004,400.00,'2022-01-03',4),
(7,1005,500.00,'2022-01-04',5);

-- COMMAND ----------

select * from default.sales;

-- COMMAND ----------

create table default.sales_north
(
  order_id int,
  product_id int,
  revenue float,
  date date,
  store_id int
);

insert into default.sales_north values
(1,1001,100.00,'2022-01-01',1),
(2,1002,200.00,'2022-01-02',2),
(3,1003,300.00,'2022-01-02',3),
(4,1004,400.00,'2022-01-03',4),
(5,1005,500.00,'2022-01-04',5);


create table default.sales_south
(
  order_id int,
  product_id int,
  revenue float,
  date date,
  store_id int
);

insert into default.sales_south values
(6,1001,100.00,'2022-01-01',1),
(7,1002,200.00,'2022-01-02',2),
(8,1003,300.00,'2022-01-02',3),
(9,1004,400.00,'2022-01-03',4),
(10,1005,500.00,'2022-01-04',5);

-- COMMAND ----------

select * from target.total_sales;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ##### SCD Type

-- COMMAND ----------

create table default.products
(
  product_id int,
  product_name string,
  category string,
  subcategory string,
  updated_at timestamp
);

insert into default.products values
(1001,'product1','category1','subcategory1',current_timestamp()),
(1002,'product2','category2','subcategory2',current_timestamp()),
(1003,'product3','category3','subcategory3',current_timestamp()),
(1004,'product4','category4','subcategory4',current_timestamp()),
(1005,'product5','category5','subcategory5',current_timestamp());
select * from default.products;

-- COMMAND ----------

select * from target.products_scd2;

-- COMMAND ----------

select * from target.products_scd1;

-- COMMAND ----------

insert into default.products values
(1004,'product4','category4','subcategory4',current_timestamp());

-- COMMAND ----------

insert into default.products values
(1004,'product4','category5','subcategory4',current_timestamp());

-- COMMAND ----------

insert into default.products values
(1004,'product4','category5','subcategory5',current_timestamp());

-- COMMAND ----------

select * from default.products;

-- COMMAND ----------

select * from target.products_scd2;

-- COMMAND ----------

select * from target.products_scd1;

-- COMMAND ----------

select * from default.products;

-- COMMAND ----------

insert into default.products values(null,'product5','category6','suncategory6',current_timestamp())

-- COMMAND ----------

select * from target.products_tbl;

-- COMMAND ----------

