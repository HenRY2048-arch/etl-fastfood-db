-- 各店铺交易统计
DROP TABLE IF EXISTS ads_shop_trade_stats;
CREATE TABLE IF NOT EXISTS ads_shop_trade_stats
(
    `dt`                    DATE COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`               INT COMMENT '店铺ID',
    `shop_name`             VARCHAR(255) COMMENT '店铺名称',
    `shop_type`             VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额',
    primary key (`dt`, `recent_days`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '各店铺交易统计';
-- 各经营模式（店铺类型）交易统计
DROP TABLE IF EXISTS ads_shop_type_trade_stats;
CREATE TABLE IF NOT EXISTS ads_shop_type_trade_stats
(
    `dt`                    DATE COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `shop_type`             VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` DECIMAL(16, 2) COMMENT '退款成功金额',
    primary key (`dt`, `recent_days`, `shop_type`)
) COMMENT '各经营模式交易统计';
-- 各省份交易统计
DROP TABLE IF EXISTS ads_province_trade_stats;
CREATE TABLE IF NOT EXISTS ads_province_trade_stats
(
    `dt`                    DATE COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `province_id`           INT COMMENT '省份ID',
    `province_name`         VARCHAR(255) COMMENT '省份名称',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` BIGINT COMMENT '退款成功金额',
    primary key (`dt`, `recent_days`, `province_id`, `province_name`)
) COMMENT '各省份交易统计';
-- 各城市交易统计
DROP TABLE IF EXISTS ads_city_trade_stats;
CREATE TABLE IF NOT EXISTS ads_city_trade_stats
(
    `dt`                    DATE COMMENT '统计日期',
    `recent_days`           TINYINT COMMENT '最近天数: 1,7,30',
    `city_id`               INT COMMENT '城市ID',
    `city_name`             VARCHAR(255) COMMENT '城市名称',
    `order_amount`          DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`           BIGINT COMMENT '下单次数',
    `order_user_count`      BIGINT COMMENT '下单人数',
    `pay_suc_amount`        DECIMAL(16, 2) COMMENT '实收金额',
    `refund_pay_suc_amount` BIGINT COMMENT '退款成功金额',
    primary key (`dt`, `recent_days`, `city_id`, `city_name`)
) COMMENT '各城市交易统计';
-- 各时段交易统计
DROP TABLE IF EXISTS ads_hour_stats;
CREATE TABLE IF NOT EXISTS ads_hour_stats
(
    `dt`               VARCHAR(255) COMMENT '统计日期',
    `hour`             VARCHAR(20) COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `order_amount`     DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`      BIGINT COMMENT '下单次数',
    `order_user_count` BIGINT COMMENT '下单人数',
    primary key (`dt`, `hour`)
) COMMENT '各时段交易统计';
-- 订单减免统计
DROP TABLE IF EXISTS ads_order_reduce_stats;
CREATE TABLE IF NOT EXISTS ads_order_reduce_stats
(
    `dt`                  VARCHAR(255) COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '累计减免（下单）金额',
    primary key (`dt`, `recent_days`)
) COMMENT '订单减免统计';
-- 各店铺订单减免统计
DROP TABLE IF EXISTS ads_shop_order_reduce_stats;
CREATE TABLE IF NOT EXISTS ads_shop_order_reduce_stats
(
    `dt`                  VARCHAR(255) COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`             INT COMMENT '店铺ID',
    `shop_name`           VARCHAR(255) COMMENT '店铺名称',
    `shop_type`           VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '累计减免（下单）金额',
    primary key (`dt`, `recent_days`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '各店铺订单减免统计';
-- 优惠分摊统计
DROP TABLE IF EXISTS ads_reduce_share_stats;
CREATE TABLE IF NOT EXISTS ads_reduce_share_stats
(
    `dt`                                  VARCHAR(255) COMMENT '统计日期',
    `recent_days`                         TINYINT COMMENT '最近天数: 1,7,30',
    `order_reduce_direct_share_amount`    DECIMAL(16, 2) COMMENT '直营店优惠分摊金额',
    `order_reduce_franchise_share_amount` DECIMAL(16, 2) COMMENT '加盟店优惠分摊金额',
    `order_reduce_company_share_amount`   DECIMAL(16, 2) COMMENT '总公司优惠分摊金额',
    primary key (`dt`, `recent_days`)
) COMMENT '优惠分摊统计';
-- 营销活动优惠统计
DROP TABLE IF EXISTS ads_promotion_trade_stats;
CREATE TABLE IF NOT EXISTS ads_promotion_trade_stats
(
    `dt`                         VARCHAR(255) COMMENT '统计日期',
    `recent_days`                TINYINT COMMENT '最近天数: 1,7,30',
    `promotion_id`               INT COMMENT '营销活动ID',
    `company_share`              DECIMAL COMMENT '活动支出公司负担比例',
    `promotion_name`             VARCHAR(255) COMMENT '营销活动名称',
    `promotion_reduce_amount`    DECIMAL(16, 2) COMMENT '活动满减金额',
    `promotion_threshold_amount` DECIMAL(16, 2) COMMENT '活动满减门槛',
    `total_reduce_amount`        DECIMAL(16, 2) COMMENT '活动累计减免（下单）金额',
    `total_activity_order_count` BIGINT COMMENT '参与活动订单数',
    `total_activity_user_count`  BIGINT COMMENT '活动参与人数',
    primary key (`dt`, `recent_days`, `promotion_id`, `company_share`, `promotion_name`, `promotion_reduce_amount`, `promotion_threshold_amount`)
) COMMENT '营销活动优惠统计';
-- 菜品规格交易统计
DROP TABLE IF EXISTS ads_product_sku_trade_stats;
CREATE TABLE IF NOT EXISTS ads_product_sku_trade_stats
(
    `dt`                  VARCHAR(255) COMMENT '统计日期',
    `recent_days`         TINYINT COMMENT '最近天数: 1,7,30',
    `product_sku_id`      INT COMMENT '菜品规格ID',
    `product_sku_name`    VARCHAR(255) COMMENT '菜品规格名称',
    `product_sku_price`   DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_amount`        DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`    BIGINT COMMENT '下单人数',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额',
    primary key (`dt`, `recent_days`, `product_sku_id`, `product_sku_name`, `product_sku_price`)
) COMMENT '菜品规格交易统计';
-- 菜品交易统计
DROP TABLE IF EXISTS ads_product_spu_trade_stats;
CREATE TABLE IF NOT EXISTS ads_product_spu_trade_stats
(
    `dt`                      VARCHAR(255) COMMENT '统计日期',
    `recent_days`             TINYINT COMMENT '最近天数: 1,7,30',
    `product_spu_id`          INT COMMENT '菜品ID',
    `product_spu_description` VARCHAR(255) COMMENT '菜品描述',
    `product_spu_name`        VARCHAR(255) COMMENT '菜品名称',
    `order_amount`            DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`        BIGINT COMMENT '下单人数',
    `order_reduce_amount`     DECIMAL(16, 2) COMMENT '下单活动减免金额',
    primary key (`dt`, `recent_days`, `product_spu_id`, `product_spu_description`, `product_spu_name`)
) COMMENT '菜品交易统计';
-- 菜品分类交易统计
DROP TABLE IF EXISTS ads_product_category_trade_stats;
CREATE TABLE IF NOT EXISTS ads_product_category_trade_stats
(
    `dt`                           VARCHAR(255) COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_category_id`          INT COMMENT '菜品分类ID',
    `product_category_description` VARCHAR(255) COMMENT '菜品分类描述',
    `product_category_name`        VARCHAR(255) COMMENT '菜品分类名称',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额',
    primary key (`dt`, `recent_days`, `product_category_id`, `product_category_description`, `product_category_name`)
) COMMENT '菜品分类交易统计';
-- 菜品交易分时统计
DROP TABLE IF EXISTS ads_product_sku_hour_stats;
CREATE TABLE IF NOT EXISTS ads_product_sku_hour_stats
(
    `dt`                VARCHAR(255) COMMENT '统计日期',
    `hour`              VARCHAR(20) COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `product_sku_id`    INT COMMENT '菜品规格ID',
    `product_sku_name`  VARCHAR(255) COMMENT '菜品规格名称',
    `product_sku_price` DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_amount`      DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`       BIGINT COMMENT '下单次数',
    `order_user_count`  BIGINT COMMENT '下单人数',
    primary key (`dt`, `hour`, `product_sku_id`, `product_sku_name`, `product_sku_price`)
) COMMENT '菜品交易分时统计';
-- 套餐交易统计
DROP TABLE IF EXISTS ads_product_group_trade_stats;
CREATE TABLE IF NOT EXISTS ads_product_group_trade_stats
(
    `dt`                           VARCHAR(255) COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_group_id`             INT COMMENT '套餐ID',
    `product_group_name`           VARCHAR(255) COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        VARCHAR(30) COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_user_count`             BIGINT COMMENT '下单人数',
    `order_reduce_amount`          DECIMAL(16, 2) COMMENT '下单活动减免金额',
    primary key (`dt`, `recent_days`, `product_group_id`, `product_group_name`, `product_group_original_price`, `product_group_price`, `product_group_sku_ids`)
) COMMENT '套餐交易统计';
-- 套餐交易分时统计
DROP TABLE IF EXISTS ads_product_group_hour_stats;
CREATE TABLE IF NOT EXISTS ads_product_group_hour_stats
(
    `dt`                           VARCHAR(255) COMMENT '统计日期',
    `hour`                         VARCHAR(20) COMMENT '时段，格式为 yyyy-MM-dd HH
                                       如：2023-06-14 00 对应的区间为
                                       [2023-06-14 00:00:00, 2023-06-14 01:00:00)',
    `product_group_id`             INT COMMENT '套餐ID',
    `product_group_name`           VARCHAR(255) COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        VARCHAR(30) COMMENT '套餐包含菜品规格ID列表',
    `order_amount`                 DECIMAL(16, 2) COMMENT '下单金额',
    `order_count`                  BIGINT COMMENT '下单次数',
    `order_user_count`             BIGINT COMMENT '下单人数',
    primary key (`dt`, `hour`, `product_group_id`, `product_group_name`, `product_group_original_price`, `product_group_price`, `product_group_sku_ids`)
) COMMENT '套餐交易分时统计';

-- 最近 1 日菜品规格活动减免（下单）金额Top10
DROP TABLE IF EXISTS ads_product_sku_reduce_amount_top10;
CREATE TABLE IF NOT EXISTS ads_product_sku_reduce_amount_top10
(
    `dt`                  VARCHAR(255) COMMENT '统计日期',
    `product_sku_id`      INT COMMENT '菜品规格ID',
    `product_sku_name`    VARCHAR(255) COMMENT '菜品规格名称',
    `product_sku_price`   DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `rk`                  TINYINT COMMENT '排名',
    primary key (`dt`, `product_sku_id`, `product_sku_name`, `product_sku_price`)
) COMMENT '最近 1 日菜品规格活动减免（下单）金额Top10';

-- 最近 1 日菜品规格活动参与订单数Top10
DROP TABLE IF EXISTS ads_product_sku_reduce_order_count_top10;
CREATE TABLE IF NOT EXISTS ads_product_sku_reduce_order_count_top10
(
    `dt`                 VARCHAR(255) COMMENT '统计日期',
    `product_sku_id`     INT COMMENT '菜品规格ID',
    `product_sku_name`   VARCHAR(255) COMMENT '菜品规格名称',
    `product_sku_price`  DECIMAL(16, 2) COMMENT '菜品规格定价',
    `order_reduce_count` BIGINT COMMENT '参与活动订单数',
    `rk`                 TINYINT COMMENT '排名',
    primary key (`dt`, `product_sku_id`, `product_sku_name`, `product_sku_price`)
) COMMENT '最近 1 日菜品规格活动参与订单数Top10';

-- 最近 1 日店铺活动减免（下单）金额Top10
DROP TABLE IF EXISTS ads_shop_reduce_amount_top10;
CREATE TABLE IF NOT EXISTS ads_shop_reduce_amount_top10
(
    `dt`                  VARCHAR(255) COMMENT '统计日期',
    `shop_id`             INT COMMENT '店铺ID',
    `shop_name`           VARCHAR(255) COMMENT '店铺名称',
    `shop_type`           VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_amount` DECIMAL(16, 2) COMMENT '下单活动减免金额',
    `rk`                  TINYINT COMMENT '排名',
    primary key (`dt`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '最近 1 日店铺活动减免（下单）金额Top10';

-- 最近 1 日店铺活动参与订单数Top10
DROP TABLE IF EXISTS ads_shop_reduce_order_count_top10;
CREATE TABLE IF NOT EXISTS ads_shop_reduce_order_count_top10
(
    `dt`                 VARCHAR(255) COMMENT '统计日期',
    `shop_id`            INT COMMENT '店铺ID',
    `shop_name`          VARCHAR(255) COMMENT '店铺名称',
    `shop_type`          VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_reduce_count` BIGINT COMMENT '参与活动订单数',
    `rk`                 TINYINT COMMENT '排名',
    primary key (`dt`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '最近 1 日店铺活动参与订单数Top10';

-- 最近 1 日店铺下单金额Top10
DROP TABLE IF EXISTS ads_shop_order_amount_top10;
CREATE TABLE IF NOT EXISTS ads_shop_order_amount_top10
(
    `dt`           VARCHAR(255) COMMENT '统计日期',
    `shop_id`      INT COMMENT '店铺ID',
    `shop_name`    VARCHAR(255) COMMENT '店铺名称',
    `shop_type`    VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名',
    primary key (`dt`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '最近 1 日店铺下单金额Top10';

-- 最近 1 日直营店下单金额Top10
DROP TABLE IF EXISTS ads_direct_shop_order_amount_top10;
CREATE TABLE IF NOT EXISTS ads_direct_shop_order_amount_top10
(
    `dt`           VARCHAR(255) COMMENT '统计日期',
    `shop_id`      INT COMMENT '店铺ID',
    `shop_name`    VARCHAR(255) COMMENT '店铺名称',
    `shop_type`    VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名',
    primary key (`dt`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '最近 1 日直营店下单金额Top10';

-- 最近 1 日加盟店下单金额Top10
DROP TABLE IF EXISTS ads_join_shop_order_amount_top10;
CREATE TABLE IF NOT EXISTS ads_join_shop_order_amount_top10
(
    `dt`           VARCHAR(255) COMMENT '统计日期',
    `shop_id`      INT COMMENT '店铺ID',
    `shop_name`    VARCHAR(255) COMMENT '店铺名称',
    `shop_type`    VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `order_amount` DECIMAL(16, 2) COMMENT '下单金额',
    `rk`           TINYINT COMMENT '排名',
    primary key (`dt`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '最近 1 日加盟店下单金额Top10';
-- 菜品评价统计
DROP TABLE IF EXISTS ads_product_spu_comment_stats;
CREATE TABLE IF NOT EXISTS ads_product_spu_comment_stats
(
    `dt`                      VARCHAR(255) COMMENT '统计日期',
    `recent_days`             TINYINT COMMENT '最近天数: 1,7,30',
    `product_spu_id`          INT COMMENT '菜品ID',
    `product_spu_description` VARCHAR(255) COMMENT '菜品描述',
    `product_spu_name`        VARCHAR(255) COMMENT '菜品名称',
    `comment_count`           BIGINT COMMENT '评价次数',
    `good_comment_count`      BIGINT COMMENT '好评次数',
    `avg_rating`              DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`       DECIMAL(16, 2) COMMENT '好评率',
    primary key (`dt`, `recent_days`, `product_spu_id`, `product_spu_description`, `product_spu_name`)
) COMMENT '菜品评价统计';
-- 套餐评价统计
DROP TABLE IF EXISTS ads_product_group_comment_stats;
CREATE TABLE IF NOT EXISTS ads_product_group_comment_stats
(
    `dt`                           VARCHAR(255) COMMENT '统计日期',
    `recent_days`                  TINYINT COMMENT '最近天数: 1,7,30',
    `product_group_id`             INT COMMENT '套餐ID',
    `product_group_name`           VARCHAR(255) COMMENT '套餐名称',
    `product_group_original_price` DECIMAL(16, 2) COMMENT '套餐原始价格',
    `product_group_price`          DECIMAL(16, 2) COMMENT '套餐当前价格',
    `product_group_sku_ids`        VARCHAR(30) COMMENT '套餐包含菜品规格ID列表',
    `comment_count`                BIGINT COMMENT '评价次数',
    `good_comment_count`           BIGINT COMMENT '好评次数',
    `avg_rating`                   DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`            DECIMAL(16, 2) COMMENT '好评率',
    primary key (`dt`, `recent_days`, `product_group_id`, `product_group_name`, `product_group_original_price`, `product_group_price`, `product_group_sku_ids`)
) COMMENT '套餐评价统计';
-- 店铺评价统计
DROP TABLE IF EXISTS ads_shop_comment_stats;
CREATE TABLE IF NOT EXISTS ads_shop_comment_stats
(
    `dt`                 VARCHAR(255) COMMENT '统计日期',
    `recent_days`        TINYINT COMMENT '最近天数: 1,7,30',
    `shop_id`            INT COMMENT '店铺ID',
    `shop_name`          VARCHAR(255) COMMENT '店铺名称',
    `shop_type`          VARCHAR(255) COMMENT '店铺类型 1:直营, 2:加盟',
    `comment_count`      BIGINT COMMENT '评价次数',
    `good_comment_count` BIGINT COMMENT '好评次数',
    `avg_rating`         DECIMAL(16, 2) COMMENT '平均评分',
    `good_comment_rate`  DECIMAL(16, 2) COMMENT '好评率',
    primary key (`dt`, `recent_days`, `shop_id`, `shop_name`, `shop_type`)
) COMMENT '店铺评价统计';

