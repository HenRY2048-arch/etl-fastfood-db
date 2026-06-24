-- 10.1 最近 1 日汇总表
-- 10.1.1 交易域店铺粒度用户下单最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_order_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_order_1d
(
    `shop_id`             STRING COMMENT '店铺ID',
    `shop_name`           STRING COMMENT '店铺名称',
    `shop_type`           STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`             STRING COMMENT '地区ID',
    `city_name`           STRING COMMENT '地区名称',
    `province_id`         STRING COMMENT '省份ID',
    `province_name`       STRING COMMENT '省份名称',
    `order_amount`        DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`         BIGINT COMMENT '下单次数',
    `order_user_count`    BIGINT COMMENT '下单人数',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单减免金额',
    `order_reduce_count`  BIGINT COMMENT '参与活动订单数'
) COMMENT '交易域店铺粒度用户下单最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_order_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.2 交易域店铺粒度用户支付成功最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_pay_suc_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_pay_suc_1d
(
    `shop_id`                     STRING COMMENT '店铺ID',
    `shop_name`                   STRING COMMENT '店铺名称',
    `shop_type`                   STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`                     STRING COMMENT '地区ID',
    `city_name`                   STRING COMMENT '地区名称',
    `province_id`                 STRING COMMENT '省份ID',
    `province_name`               STRING COMMENT '省份名称',
    `pay_suc_amount`              DECIMAL(16, 2) COMMENT '支付成功金额',
    `reduce_shop_share_amount`    DECIMAL(16, 2) COMMENT '店铺优惠分摊支出金额',
    `reduce_company_share_amount` DECIMAL(16, 2) COMMENT '总公司优惠分摊支出金额'
) COMMENT '交易域店铺粒度用户支付成功最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_pay_suc_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.3 交易域店铺粒度退款成功最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_refund_pay_suc_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_refund_pay_suc_1d
(
    `shop_id`               STRING COMMENT '店铺ID',
    `shop_name`             STRING COMMENT '店铺名称',
    `shop_type`             STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`               STRING COMMENT '地区ID',
    `city_name`             STRING COMMENT '地区名称',
    `province_id`           STRING COMMENT '省份ID',
    `province_name`         STRING COMMENT '省份名称',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额'
) COMMENT '交易域店铺粒度退款成功最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_refund_pay_suc_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.4 交易域营销活动粒度用户下单最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_promotion_order_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_promotion_order_1d
(
    `promotion_id`               STRING COMMENT '营销活动ID',
    `company_share`              DECIMAL COMMENT '活动支出公司负担比例',
    `promotion_name`             STRING COMMENT '营销活动名称',
    `promotion_reduce_amount`    DECIMAL(16, 2) COMMENT '活动满减金额',
    `promotion_threshold_amount` DECIMAL(16, 2) COMMENT '活动满减门槛',
    `total_reduce_amount`        DECIMAL(16, 2) COMMENT '活动累计减免金额',
    `total_activity_order_count` BIGINT COMMENT '参与活动订单数',
    `total_activity_user_count`  BIGINT COMMENT '活动参与人数'
) COMMENT '交易域营销活动粒度用户下单最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_promotion_order_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.5 交易域菜品规格粒度用户下单最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_product_sku_order_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_product_sku_order_1d
(
    `product_sku_id`               STRING COMMENT '菜品规格ID',
    `product_sku_name`             STRING COMMENT '菜品规格名称',
    `product_sku_price`            STRING COMMENT '菜品规格定价',
    `product_spu_id`               STRING COMMENT '菜品ID',
    `product_spu_description`      STRING COMMENT '菜品描述',
    `product_spu_name`             STRING COMMENT '菜品名称',
    `product_category_id`          STRING COMMENT '菜品分类ID',
    `product_category_description` STRING COMMENT '菜品分类描述',
    `product_category_name`        STRING COMMENT '菜品分类名称',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_count`            BIGINT COMMENT '参与活动订单数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '交易域菜品规格粒度用户下单最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_product_sku_order_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.6 交易域套餐粒度用户下单最近 1 日汇总表
DROP TABLE IF EXISTS dws_trade_product_group_order_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_product_group_order_1d
(
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '交易域套餐粒度用户下单最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_product_group_order_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.7 互动域菜品粒度用户评价最近 1 日汇总表
DROP TABLE IF EXISTS dws_interaction_product_spu_comment_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_product_spu_comment_1d
(
    `product_spu_id`          STRING COMMENT '菜品ID',
    `product_spu_description` STRING COMMENT '菜品描述',
    `product_spu_name`        STRING COMMENT '菜品名称',
    `comment_count`           BIGINT COMMENT '评价次数',
    `good_comment_count`      BIGINT COMMENT '好评次数'
) COMMENT '互动域菜品粒度用户评价最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_product_spu_comment_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.8 互动域套餐粒度用户评价最近 1 日汇总表
DROP TABLE IF EXISTS dws_interaction_product_group_comment_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_product_group_comment_1d
(
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `comment_count`                BIGINT COMMENT '评价次数',
    `good_comment_count`           BIGINT COMMENT '好评次数',
    `total_comment_rating`         BIGINT COMMENT '总评分'
) COMMENT '互动域套餐粒度用户评价最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_product_group_comment_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.1.9 互动域店铺粒度用户评价最近 1 日汇总表
DROP TABLE IF EXISTS dws_interaction_shop_comment_1d;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_shop_comment_1d
(
    `shop_id`            STRING COMMENT '店铺ID',
    `shop_name`          STRING COMMENT '店铺名称',
    `shop_type`          STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `comment_count`      BIGINT COMMENT '评价次数',
    `good_comment_count` BIGINT COMMENT '好评次数'
) COMMENT '互动域店铺粒度用户评价最近 1 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_shop_comment_1d'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2 最近 n 日汇总报表
-- 10.2.1 交易域店铺粒度用户下单最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_order_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_order_nd
(
    `shop_id`             STRING COMMENT '店铺ID',
    `shop_name`           STRING COMMENT '店铺名称',
    `shop_type`           STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`             STRING COMMENT '地区ID',
    `city_name`           STRING COMMENT '地区名称',
    `province_id`         STRING COMMENT '省份ID',
    `province_name`       STRING COMMENT '省份名称',
    `order_amount`        DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`         BIGINT COMMENT '下单次数',
    `order_user_count`    BIGINT COMMENT '下单人数',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单减免金额',
    `order_reduce_count`  BIGINT COMMENT '参与活动订单数',
    `recent_days`         TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域店铺粒度用户下单最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_order_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.2 交易域店铺粒度用户支付成功最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_pay_suc_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_pay_suc_nd
(
    `shop_id`                     STRING COMMENT '店铺ID',
    `shop_name`                   STRING COMMENT '店铺名称',
    `shop_type`                   STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`                     STRING COMMENT '地区ID',
    `city_name`                   STRING COMMENT '地区名称',
    `province_id`                 STRING COMMENT '省份ID',
    `province_name`               STRING COMMENT '省份名称',
    `pay_suc_amount`              DECIMAL(16, 2) COMMENT '支付成功金额',
    `reduce_shop_share_amount`    DECIMAL(16, 2) COMMENT '店铺优惠分摊支出金额',
    `reduce_company_share_amount` DECIMAL(16, 2) COMMENT '总公司优惠分摊支出金额',
    `recent_days`                 TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域店铺粒度用户支付成功最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_pay_suc_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.3 交易域店铺粒度退款成功最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_shop_refund_pay_suc_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_shop_refund_pay_suc_nd
(
    `shop_id`               STRING COMMENT '店铺ID',
    `shop_name`             STRING COMMENT '店铺名称',
    `shop_type`             STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `city_id`               STRING COMMENT '地区ID',
    `city_name`             STRING COMMENT '地区名称',
    `province_id`           STRING COMMENT '省份ID',
    `province_name`         STRING COMMENT '省份名称',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额',
    `recent_days`           TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域店铺粒度退款成功最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_shop_refund_pay_suc_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.4 交易域营销活动粒度用户下单最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_promotion_order_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_promotion_order_nd
(
    `promotion_id`               STRING COMMENT '营销活动ID',
    `company_share`              DECIMAL COMMENT '活动支出公司负担比例',
    `promotion_name`             STRING COMMENT '营销活动名称',
    `promotion_reduce_amount`    DECIMAL(16, 2) COMMENT '活动满减金额',
    `promotion_threshold_amount` DECIMAL(16, 2) COMMENT '活动满减门槛',
    `total_reduce_amount`        DECIMAL(16, 2) COMMENT '活动累计减免金额',
    `total_activity_order_count` BIGINT COMMENT '参与活动订单数',
    `total_activity_user_count`  BIGINT COMMENT '活动参与人数',
    `recent_days`                TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域营销活动粒度用户下单最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_promotion_order_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.5 交易域菜品规格粒度用户下单最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_product_sku_order_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_product_sku_order_nd
(
    `product_sku_id`               STRING COMMENT '菜品规格ID',
    `product_sku_name`             STRING COMMENT '菜品规格名称',
    `product_sku_price`            STRING COMMENT '菜品规格定价',
    `product_spu_id`               STRING COMMENT '菜品ID',
    `product_spu_description`      STRING COMMENT '菜品描述',
    `product_spu_name`             STRING COMMENT '菜品名称',
    `product_category_id`          STRING COMMENT '菜品分类ID',
    `product_category_description` STRING COMMENT '菜品分类描述',
    `product_category_name`        STRING COMMENT '菜品分类名称',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_count`            BIGINT COMMENT '参与活动订单数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `recent_days`                  TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域菜品规格粒度用户下单最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_product_sku_order_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.6 交易域套餐粒度用户下单最近 n 日汇总表
DROP TABLE IF EXISTS dws_trade_product_group_order_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_trade_product_group_order_nd
(
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `recent_days`                  TINYINT COMMENT '最近天数: 7,30'
) COMMENT '交易域套餐粒度用户下单最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_trade_product_group_order_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.7 互动域菜品粒度用户评价最近 n 日汇总表
DROP TABLE IF EXISTS dws_interaction_product_spu_comment_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_product_spu_comment_nd
(
    `product_spu_id`          STRING COMMENT '菜品ID',
    `product_spu_description` STRING COMMENT '菜品描述',
    `product_spu_name`        STRING COMMENT '菜品名称',
    `comment_count`           BIGINT COMMENT '评价次数',
    `good_comment_count`      BIGINT COMMENT '好评次数',
    `recent_days`             TINYINT COMMENT '最近天数: 7,30'
) COMMENT '互动域菜品粒度用户评价最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_product_spu_comment_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.8 互动域套餐粒度用户评价最近 n 日汇总表
DROP TABLE IF EXISTS dws_interaction_product_group_comment_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_product_group_comment_nd
(
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `comment_count`                BIGINT COMMENT '评价次数',
    `good_comment_count`           BIGINT COMMENT '好评次数',
    `total_comment_rating`         BIGINT COMMENT '总评分',
    `recent_days`                  TINYINT COMMENT '最近天数: 7,30'
) COMMENT '互动域套餐粒度用户评价最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_product_group_comment_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 10.2.9 互动域店铺粒度用户评价最近 n 日汇总表
DROP TABLE IF EXISTS dws_interaction_shop_comment_nd;
CREATE EXTERNAL TABLE IF NOT EXISTS dws_interaction_shop_comment_nd
(
    `shop_id`            STRING COMMENT '店铺ID',
    `shop_name`          STRING COMMENT '店铺名称',
    `shop_type`          STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `comment_count`      BIGINT COMMENT '评价次数',
    `good_comment_count` BIGINT COMMENT '好评次数',
    `recent_days`        TINYINT COMMENT '最近天数: 7,30'
) COMMENT '互动域店铺粒度用户评价最近 n 日汇总表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dws/dws_interaction_shop_comment_nd'
    TBLPROPERTIES ('orc.compress' = 'snappy');