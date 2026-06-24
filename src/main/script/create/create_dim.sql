-- 8.1 顾客维度表
DROP TABLE IF EXISTS dim_customer_zip;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_customer_zip
(
    `id`           STRING COMMENT '顾客ID',
    `phone_number` STRING COMMENT '手机号',
    `username`     STRING COMMENT '用户名',
    `start_date`   STRING COMMENT '起始日期',
    `end_date`     STRING COMMENT '结束日期'
) COMMENT '顾客维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_customer_zip'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 8.2 菜品维度表
DROP TABLE IF EXISTS dim_product_sku_full;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_product_sku_full
(
    `id`                           STRING COMMENT '菜品规格ID',
    `name`                         STRING COMMENT '规格名称',
    `price`                        DECIMAL(16, 2) COMMENT '价格',
    `product_category_id`          STRING COMMENT '所属分类',
    `product_category_description` STRING COMMENT '所属分类描述',
    `product_category_name`        STRING COMMENT '所属分类名称',
    `product_spu_id`               STRING COMMENT '所属菜品',
    `product_spu_description`      STRING COMMENT '所属菜品描述',
    `product_spu_name`             STRING COMMENT '所属菜品名称',
    `product_spu_attr`             ARRAY<STRUCT<
                                       product_spu_attr_id:STRING,
                                       product_spu_attr_name:STRING,
                                       attr_values:ARRAY<STRUCT<
                                           product_spu_attr_value_id:STRING,
                                           product_spu_attr_value:STRING>>>> COMMENT '菜品属性值'
) COMMENT '菜品维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_product_sku_full'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 8.3 套餐维度表
DROP TABLE IF EXISTS dim_product_group_full;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_product_group_full
(
    `id`              STRING COMMENT '套餐ID',
    `name`            STRING COMMENT '套餐名称',
    `original_price`  DECIMAL(16, 2) COMMENT '套餐原价',
    `price`           DECIMAL(16, 2) COMMENT '套餐价格',
    `product_sku_ids` ARRAY<STRING> COMMENT '菜品规格ID列表'
) COMMENT '套餐维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_product_group_full'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 8.4 优惠活动维度表
DROP TABLE IF EXISTS dim_promotion_full;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_promotion_full
(
    `id`               STRING COMMENT '优惠活动ID',
    `company_share`    DECIMAL(16, 2) COMMENT '公司负担比例',
    `name`             STRING COMMENT '活动名称',
    `reduce_amount`    DECIMAL(16, 2) COMMENT '满减金额',
    `threshold_amount` DECIMAL(16, 2) COMMENT '满减门槛'
) COMMENT '优惠活动维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_promotion_full'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 8.5 行政区划维度表
DROP TABLE IF EXISTS dim_region_full;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_region_full
(
    `id`              STRING COMMENT '地区ID',
    `level`           STRING COMMENT '行政级别: 1.省级 2.地市级',
    `name`            STRING COMMENT '区划名称',
    `superior_region` STRING COMMENT '上级区划',
    `zip_code`        STRING COMMENT '邮编'
) COMMENT '行政区划维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_region_full'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 8.6 店铺维度表
DROP TABLE IF EXISTS dim_shop_full;
CREATE EXTERNAL TABLE IF NOT EXISTS dim_shop_full
(
    `id`           STRING COMMENT '商店ID',
    `name`         STRING COMMENT '商铺名称',
    `phone_number` STRING COMMENT '联系电话',
    `type`         STRING COMMENT '商铺类型：1.直营 2加盟',
    `region_id`    STRING COMMENT '地区'
) COMMENT '店铺维度表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dim/dim_shop_full'
    TBLPROPERTIES ('orc.compress' = 'snappy');
