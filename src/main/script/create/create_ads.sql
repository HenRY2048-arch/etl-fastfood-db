-- 1. 交易主题
-- 1.1 各店铺交易统计
-- 最近 1/7/30 日各店铺下单金额
-- 最近 1/7/30 日各店铺下单次数
-- 最近 1/7/30 日各店铺下单人数
-- 最近 1/7/30 日各店铺实收金额
-- 最近 1/7/30 日各店铺退款成功金额
DROP TABLE IF EXISTS ads_shop_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_trade_stats
(
    `dt`                    STRING COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`               STRING COMMENT '店铺ID',
    `shop_name`             STRING COMMENT '店铺名称',
    `shop_type`             STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额'
) COMMENT '各店铺交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_trade_stats';

-- 1.2 各经营模式（店铺类型）交易统计
-- 最近 1/7/30 日各经营模式下单金额
-- 最近 1/7/30 日各经营模式下单次数
-- 最近 1/7/30 日各经营模式下单人数
-- 最近 1/7/30 日各经营模式实收金额
-- 最近 1/7/30 日各经营模式退款成功金额
DROP TABLE IF EXISTS ads_shop_type_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_type_trade_stats
(
    `dt`                    STRING COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `shop_type`             STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额'
) COMMENT '各经营模式交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_type_trade_stats';

-- 1.3 各省份交易统计
-- 最近 1/7/30 日各省份下单金额
-- 最近 1/7/30 日各省份下单次数
-- 最近 1/7/30 日各省份下单人数
-- 最近 1/7/30 日各省份实收金额
-- 最近 1/7/30 日各省份退款成功金额
DROP TABLE IF EXISTS ads_province_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_province_trade_stats
(
    `dt`                    STRING COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `province_id`           STRING COMMENT '省份ID',
    `province_name`         STRING COMMENT '省份名称',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` BIGINT COMMENT '退款成功金额'
) COMMENT '各省份交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_province_trade_stats';

-- 1.4 各城市交易统计
-- 最近 1/7/30 日各城市下单金额
-- 最近 1/7/30 日各城市下单次数
-- 最近 1/7/30 日各城市下单人数
-- 最近 1/7/30 日各城市实收金额
-- 最近 1/7/30 日各城市退款成功金额
DROP TABLE IF EXISTS ads_city_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_city_trade_stats
(
    `dt`                    STRING COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `city_id`               STRING COMMENT '城市ID',
    `city_name`             STRING COMMENT '城市名称',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` BIGINT COMMENT '退款成功金额'
) COMMENT '各城市交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_city_trade_stats';

-- 1.5 各时段交易统计
-- 最近 1 日各时段下单金额
-- 最近 1 日各时段下单次数
-- 最近 1 日各时段下单人数
DROP TABLE IF EXISTS ads_hour_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_hour_stats
(
    `dt`               STRING COMMENT '统计日期',
    `hour`             STRING COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `order_amount`     DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`      BIGINT COMMENT '下单次数',
    `order_user_count` BIGINT COMMENT '下单人数'
) COMMENT '各时段交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_hour_stats';

-- 2. 活动主题
-- 2.1 订单减免统计
-- 最近 1/7/30 日累计减免（下单）金额
DROP TABLE IF EXISTS ads_order_reduce_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_order_reduce_stats
(
    `dt`                  STRING COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '累计减免（下单）金额'
) COMMENT '订单减免统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_order_reduce_stats';

-- 最近 1/7/30 日各店铺减免（下单）金额
DROP TABLE IF EXISTS ads_shop_order_reduce_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_order_reduce_stats
(
    `dt`                  STRING COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`             STRING COMMENT '店铺ID',
    `shop_name`           STRING COMMENT '店铺名称',
    `shop_type`           STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '累计减免（下单）金额'
) COMMENT '各店铺订单减免统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_order_reduce_stats';

-- 2.2 优惠分摊统计
-- 最近 1/7/30 日直营店优惠分摊支出金额
-- 最近 1/7/30 日加盟店优惠分摊支出金额
-- 最近 1/7/30 日总公司优惠分摊支出金额
DROP TABLE IF EXISTS ads_reduce_share_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_reduce_share_stats
(
    `dt`                                  STRING COMMENT '统计日期',
    `recent_days`                         TINYINT COMMENT '最近天数: 1,7,30',
    `order_reduce_direct_share_amount`    DECIMAL(16, 2) COMMENT '直营店优惠分摊金额',
    `order_reduce_franchise_share_amount` DECIMAL(16, 2) COMMENT '加盟店优惠分摊金额',
    `order_reduce_company_share_amount`   DECIMAL(16, 2) COMMENT '总公司优惠分摊金额'
) COMMENT '优惠分摊统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_reduce_share_stats';

-- 2.3 营销活动优惠统计
-- 最近 1/7/30 日各活动累计减免（下单）金额
-- 最近 1/7/30 日各活动订单数
-- 最近 1/7/30 日各活动参与（下单）人数
-- 只考虑有订单的活动
DROP TABLE IF EXISTS ads_promotion_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_promotion_trade_stats
(
    `dt`                         STRING COMMENT '统计日期',
    `recent_days`                TINYINT COMMENT '最近天数: 1,7,30',
    `promotion_id`               STRING COMMENT '营销活动ID',
    `company_share`              DECIMAL COMMENT '活动支出公司负担比例',
    `promotion_name`             STRING COMMENT '营销活动名称',
    `promotion_reduce_amount`    DECIMAL(16, 2) COMMENT '活动满减金额',
    `promotion_threshold_amount` DECIMAL(16, 2) COMMENT '活动满减门槛',
    `total_reduce_amount`        DECIMAL(16, 2) COMMENT '活动累计减免（下单）金额',
    `total_activity_order_count` BIGINT COMMENT '参与活动订单数',
    `total_activity_user_count`  BIGINT COMMENT '活动参与人数'
) COMMENT '营销活动优惠统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_promotion_trade_stats';

-- 3. 菜品主题
-- 3.1 菜品交易统计
-- 最近 1/7/30 日各菜品规格下单金额
-- 最近 1/7/30 日各菜品规格下单人数
-- 最近 1/7/30 日各菜品规格下单活动减免金额
DROP TABLE IF EXISTS ads_product_sku_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_sku_trade_stats
(
    `dt`                  STRING COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `product_sku_id`      STRING COMMENT '菜品规格ID',
    `product_sku_name`    STRING COMMENT '菜品规格名称',
    `product_sku_price`   DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_amount`        DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`    BIGINT COMMENT '下单人数',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '菜品规格交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_sku_trade_stats';

-- 最近 1/7/30 日各菜品下单金额
-- 最近 1/7/30 日各菜品下单人数
-- 最近 1/7/30 日各菜品下单活动减免金额
DROP TABLE IF EXISTS ads_product_spu_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_spu_trade_stats
(
    `dt`                      STRING COMMENT '统计日期',
    `recent_days`             TINYINT COMMENT '最近天数: 1,7,30',
    `product_spu_id`          STRING COMMENT '菜品ID',
    `product_spu_description` STRING COMMENT '菜品描述',
    `product_spu_name`        STRING COMMENT '菜品名称',
    `order_amount`            DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`        BIGINT COMMENT '下单人数',
    `order_reduce_amount`     DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '菜品交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_spu_trade_stats';

-- 最近 1/7/30 日各类别菜品下单金额
-- 最近 1/7/30 日各类别菜品下单人数
-- 最近 1/7/30 日各类别菜品下单活动减免金额
DROP TABLE IF EXISTS ads_product_category_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_category_trade_stats
(
    `dt`                           STRING COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_category_id`          STRING COMMENT '菜品分类ID',
    `product_category_description` STRING COMMENT '菜品分类描述',
    `product_category_name`        STRING COMMENT '菜品分类名称',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '菜品分类交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_category_trade_stats';

-- 3.2 菜品交易分时统计
-- 最近 1 日各菜品规格各时段下单金额
-- 最近 1 日各菜品规格各时段下单次数
-- 最近 1 日各菜品规格各时段下单人数
DROP TABLE IF EXISTS ads_product_sku_hour_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_sku_hour_stats
(
    `dt`                STRING COMMENT '统计日期',
    `hour`              STRING COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `product_sku_id`    STRING COMMENT '菜品规格ID',
    `product_sku_name`  STRING COMMENT '菜品规格名称',
    `product_sku_price` DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_amount`      DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`       BIGINT COMMENT '下单次数',
    `order_user_count`  BIGINT COMMENT '下单人数'
) COMMENT '菜品交易分时统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_sku_hour_stats';

-- 3.3 套餐交易统计
-- 最近 1/7/30 日各套餐下单金额
-- 最近 1/7/30 日各套餐下单人数
-- 最近 1/7/30 日各套餐下单活动减免金额
DROP TABLE IF EXISTS ads_product_group_trade_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_group_trade_stats
(
    `dt`                           STRING COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额'
) COMMENT '套餐交易统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_group_trade_stats';

-- 3.4 套餐交易分时统计
-- 最近 1 日各套餐各时段下单金额
-- 最近 1 日各套餐各时段下单次数
-- 最近 1 日各套餐各时段下单人数
DROP TABLE IF EXISTS ads_product_group_hour_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_group_hour_stats
(
    `dt`                           STRING COMMENT '统计日期',
    `hour`                         STRING COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`                  BIGINT COMMENT '下单次数',
    `order_user_count`             BIGINT COMMENT '下单人数'
) COMMENT '套餐交易分时统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_group_hour_stats';

-- 4. 排行主题
-- 4.1 活动排行统计
-- 最近 1 日菜品规格活动减免（下单）金额Top10
DROP TABLE IF EXISTS ads_product_sku_reduce_amount_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_sku_reduce_amount_top10
(
    `dt`                  STRING COMMENT '统计日期',
    `product_sku_id`      STRING COMMENT '菜品规格ID',
    `product_sku_name`    STRING COMMENT '菜品规格名称',
    `product_sku_price`   DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `rk`                  TINYINT COMMENT '排名'
) COMMENT '最近 1 日菜品规格活动减免（下单）金额Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_sku_reduce_amount_top10';

-- 最近 1 日菜品规格活动参与订单数Top10
DROP TABLE IF EXISTS ads_product_sku_reduce_order_count_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_sku_reduce_order_count_top10
(
    `dt`                 STRING COMMENT '统计日期',
    `product_sku_id`     STRING COMMENT '菜品规格ID',
    `product_sku_name`   STRING COMMENT '菜品规格名称',
    `product_sku_price`  DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_reduce_count` BIGINT COMMENT '参与活动订单数',
    `rk`                 TINYINT COMMENT '排名'
) COMMENT '最近 1 日菜品规格活动参与订单数Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_sku_reduce_order_count_top10';

-- 最近 1 日店铺活动减免（下单）金额Top10
DROP TABLE IF EXISTS ads_shop_reduce_amount_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_reduce_amount_top10
(
    `dt`                  STRING COMMENT '统计日期',
    `shop_id`             STRING COMMENT '店铺ID',
    `shop_name`           STRING COMMENT '店铺名称',
    `shop_type`           STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `rk`                  TINYINT COMMENT '排名'
) COMMENT '最近 1 日店铺活动减免（下单）金额Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_reduce_amount_top10';

-- 最近 1 日店铺活动参与订单数Top10
DROP TABLE IF EXISTS ads_shop_reduce_order_count_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_reduce_order_count_top10
(
    `dt`                 STRING COMMENT '统计日期',
    `shop_id`            STRING COMMENT '店铺ID',
    `shop_name`          STRING COMMENT '店铺名称',
    `shop_type`          STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_count` BIGINT COMMENT '参与活动订单数',
    `rk`                 TINYINT COMMENT '排名'
) COMMENT '最近 1 日店铺活动参与订单数Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_reduce_order_count_top10';

-- 4.2 店铺排行统计
-- 最近 1 日店铺下单金额Top10
DROP TABLE IF EXISTS ads_shop_order_amount_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_order_amount_top10
(
    `dt`           STRING COMMENT '统计日期',
    `shop_id`      STRING COMMENT '店铺ID',
    `shop_name`    STRING COMMENT '店铺名称',
    `shop_type`    STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名'
) COMMENT '最近 1 日店铺下单金额Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_order_amount_top10';

-- 最近 1 日直营店下单金额Top10
DROP TABLE IF EXISTS ads_direct_shop_order_amount_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_direct_shop_order_amount_top10
(
    `dt`           STRING COMMENT '统计日期',
    `shop_id`      STRING COMMENT '店铺ID',
    `shop_name`    STRING COMMENT '店铺名称',
    `shop_type`    STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名'
) COMMENT '最近 1 日直营店下单金额Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_direct_shop_order_amount_top10';

-- 最近 1 日加盟店下单金额Top10
DROP TABLE IF EXISTS ads_join_shop_order_amount_top10;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_join_shop_order_amount_top10
(
    `dt`           STRING COMMENT '统计日期',
    `shop_id`      STRING COMMENT '店铺ID',
    `shop_name`    STRING COMMENT '店铺名称',
    `shop_type`    STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名'
) COMMENT '最近 1 日加盟店下单金额Top10'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_join_shop_order_amount_top10';

-- 5. 评价主题
-- 5.1 菜品评价统计
-- 最近 1/7/30 日各菜品评价次数
-- 最近 1/7/30 日各菜品好评次数
-- 最近 1/7/30 日各菜品平均评分
-- 最近 1/7/30 日各菜品好评率
DROP TABLE IF EXISTS ads_product_spu_comment_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_spu_comment_stats
(
    `dt`                      STRING COMMENT '统计日期',
    `recent_days`             TINYINT COMMENT '最近天数: 1,7,30',
    `product_spu_id`          STRING COMMENT '菜品ID',
    `product_spu_description` STRING COMMENT '菜品描述',
    `product_spu_name`        STRING COMMENT '菜品名称',
    `comment_count`           BIGINT COMMENT '评价次数',
    `good_comment_count`      BIGINT COMMENT '好评次数',
    `avg_rating`              DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`       DECIMAL(16, 2) COMMENT '好评率'
) COMMENT '菜品评价统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_spu_comment_stats';

-- 5.2 套餐评价统计
-- 最近 1/7/30 日各套餐评价次数
-- 最近 1/7/30 日各套餐好评次数
-- 最近 1/7/30 日各套餐平均评分
-- 最近 1/7/30 日各套餐好评率
DROP TABLE IF EXISTS ads_product_group_comment_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_product_group_comment_stats
(
    `dt`                           STRING COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_group_id`             STRING COMMENT '套餐ID',
    `product_group_name`           STRING COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        ARRAY<STRING> COMMENT '套餐包含菜品规格ID列表',
    `comment_count`                BIGINT COMMENT '评价次数',
    `good_comment_count`           BIGINT COMMENT '好评次数',
    `avg_rating`                   DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`            DECIMAL(16, 2) COMMENT '好评率'
) COMMENT '套餐评价统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_product_group_comment_stats';

-- 5.3 店铺评价统计
-- 最近 1/7/30 日各店铺评价次数
-- 最近 1/7/30 日各店铺好评次数
-- 最近 1/7/30 日各店铺平均评分
-- 最近 1/7/30 日各店铺好评率
DROP TABLE IF EXISTS ads_shop_comment_stats;
CREATE EXTERNAL TABLE IF NOT EXISTS ads_shop_comment_stats
(
    `dt`                 STRING COMMENT '统计日期',
    `recent_days`        TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`            STRING COMMENT '店铺ID',
    `shop_name`          STRING COMMENT '店铺名称',
    `shop_type`          STRING COMMENT '店铺类型 1:直营, 2:加盟',
    `comment_count`      BIGINT COMMENT '评价次数',
    `good_comment_count` BIGINT COMMENT '好评次数',
    `avg_rating`         DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`  DECIMAL(16, 2) COMMENT '好评率'
) COMMENT '店铺评价统计'
    ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
    LOCATION '/warehouse/fast_food/ads/ads_shop_comment_stats';