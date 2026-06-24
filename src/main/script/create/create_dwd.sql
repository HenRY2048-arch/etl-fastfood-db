-- 9.1 交易域下单事务事实表
DROP TABLE IF EXISTS dwd_trade_order_detail_inc;
CREATE EXTERNAL TABLE IF NOT EXISTS dwd_trade_order_detail_inc
(
    `id`                          STRING COMMENT '订单明细ID',
    `order_time`                  STRING COMMENT '下单时间',
    `order_date`                  STRING COMMENT '下单日期',
    `split_original_amount`       DECIMAL(16, 2) COMMENT '分摊原始金额',
    `split_reduce_amount`         DECIMAL(16, 2) COMMENT '分摊优惠金额',
    `split_actual_amount`         DECIMAL(16, 2) COMMENT '分摊实际金额',
    `split_group_original_amount` DECIMAL(16, 2) COMMENT '套餐分摊原始金额',
    `split_group_reduce_amount`   DECIMAL(16, 2) COMMENT '套餐分摊优惠金额',
    `split_group_actual_amount`   DECIMAL(16, 2) COMMENT '套餐分摊实际金额',
    `sku_num`                     INT COMMENT '数量',
    `customer_id`                 STRING COMMENT '下单用户',
    `order_info_id`               STRING COMMENT '订单ID',
    `product_group_id`            STRING COMMENT '套餐ID',
    `product_sku_id`              STRING COMMENT '菜品ID',
    `shop_id`                     STRING COMMENT '下单店铺',
    `promotion_id`                STRING COMMENT '关联优惠记录'
) COMMENT '交易域下单事务事实表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dwd/dwd_trade_order_detail_inc'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 9.2 交易域支付成功事务事实表
DROP TABLE IF EXISTS dwd_trade_pay_suc_detail_inc;
CREATE EXTERNAL TABLE IF NOT EXISTS dwd_trade_pay_suc_detail_inc
(
    `id`                          STRING COMMENT '订单明细ID',
    `pay_suc_time`                STRING COMMENT '支付成功时间',
    `pay_suc_date`                STRING COMMENT '支付成功日期',
    `split_original_amount`       DECIMAL(16, 2) COMMENT '分摊原始金额',
    `split_reduce_amount`         DECIMAL(16, 2) COMMENT '分摊优惠金额',
    `split_actual_amount`         DECIMAL(16, 2) COMMENT '分摊实际金额',
    `split_group_original_amount` DECIMAL(16, 2) COMMENT '套餐分摊原始金额',
    `split_group_reduce_amount`   DECIMAL(16, 2) COMMENT '套餐分摊优惠金额',
    `split_group_actual_amount`   DECIMAL(16, 2) COMMENT '套餐分摊实际金额',
    `sku_num`                     INT COMMENT '数量',
    `customer_id`                 STRING COMMENT '下单用户',
    `order_info_id`               STRING COMMENT '订单ID',
    `product_group_id`            STRING COMMENT '套餐ID',
    `product_sku_id`              STRING COMMENT '菜品ID',
    `shop_id`                     STRING COMMENT '下单店铺',
    `promotion_id`                STRING COMMENT '关联优惠记录'
) COMMENT '交易域支付成功事务事实表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dwd/dwd_trade_pay_suc_detail_inc'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 9.3 交易域退单事务事实表
DROP TABLE IF EXISTS dwd_trade_refund_detail_inc;
CREATE EXTERNAL TABLE IF NOT EXISTS dwd_trade_refund_detail_inc
(
    `id`                          STRING COMMENT '订单明细ID',
    `refund_time`                 STRING COMMENT '退单发起时间',
    `refund_date`                 STRING COMMENT '退单发起日期',
    `split_original_amount`       DECIMAL(16, 2) COMMENT '分摊原始金额',
    `split_reduce_amount`         DECIMAL(16, 2) COMMENT '分摊优惠金额',
    `split_actual_amount`         DECIMAL(16, 2) COMMENT '分摊实际金额',
    `split_group_original_amount` DECIMAL(16, 2) COMMENT '套餐分摊原始金额',
    `split_group_reduce_amount`   DECIMAL(16, 2) COMMENT '套餐分摊优惠金额',
    `split_group_actual_amount`   DECIMAL(16, 2) COMMENT '套餐分摊实际金额',
    `sku_num`                     INT COMMENT '数量',
    `customer_id`                 STRING COMMENT '下单用户',
    `order_info_id`               STRING COMMENT '订单ID',
    `product_group_id`            STRING COMMENT '套餐ID',
    `product_sku_id`              STRING COMMENT '菜品ID',
    `shop_id`                     STRING COMMENT '下单店铺',
    `promotion_id`                STRING COMMENT '关联优惠记录'
) COMMENT '交易域退单事务事实表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dwd/dwd_trade_refund_detail_inc'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 9.4 交易域退款成功事务事实表
DROP TABLE IF EXISTS dwd_trade_refund_payment_inc;
CREATE EXTERNAL TABLE IF NOT EXISTS dwd_trade_refund_payment_inc
(
    `id`                          STRING COMMENT '订单明细ID',
    `refund_pay_suc_time`         STRING COMMENT '退款成功时间',
    `refund_pay_suc_date`         STRING COMMENT '退款成功日期',
    `split_original_amount`       DECIMAL(16, 2) COMMENT '分摊原始金额',
    `split_reduce_amount`         DECIMAL(16, 2) COMMENT '分摊优惠金额',
    `split_actual_amount`         DECIMAL(16, 2) COMMENT '分摊实际金额',
    `split_group_original_amount` DECIMAL(16, 2) COMMENT '套餐分摊原始金额',
    `split_group_reduce_amount`   DECIMAL(16, 2) COMMENT '套餐分摊优惠金额',
    `split_group_actual_amount`   DECIMAL(16, 2) COMMENT '套餐分摊实际金额',
    `sku_num`                     INT COMMENT '数量',
    `customer_id`                 STRING COMMENT '下单用户',
    `order_info_id`               STRING COMMENT '订单ID',
    `product_group_id`            STRING COMMENT '套餐ID',
    `product_sku_id`              STRING COMMENT '菜品ID',
    `shop_id`                     STRING COMMENT '下单店铺',
    `promotion_id`                STRING COMMENT '关联优惠记录'
) COMMENT '交易域退款成功事务事实表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dwd/dwd_trade_refund_payment_inc'
    TBLPROPERTIES ('orc.compress' = 'snappy');

-- 9.5 互动域评价事务事实表
DROP TABLE IF EXISTS dwd_interaction_comment_inc;
CREATE EXTERNAL TABLE IF NOT EXISTS dwd_interaction_comment_inc
(
    `id`                          STRING COMMENT '订单明细ID',
    `comment_time`                STRING COMMENT '评价时间',
    `comment_date`                STRING COMMENT '评价日期',
    `split_original_amount`       DECIMAL(16, 2) COMMENT '分摊原始金额',
    `split_reduce_amount`         DECIMAL(16, 2) COMMENT '分摊优惠金额',
    `split_actual_amount`         DECIMAL(16, 2) COMMENT '分摊实际金额',
    `split_group_original_amount` DECIMAL(16, 2) COMMENT '套餐分摊原始金额',
    `split_group_reduce_amount`   DECIMAL(16, 2) COMMENT '套餐分摊优惠金额',
    `split_group_actual_amount`   DECIMAL(16, 2) COMMENT '套餐分摊实际金额',
    `rating`                      TINYINT COMMENT '评分',
    `sku_num`                     INT COMMENT '数量',
    `customer_id`                 STRING COMMENT '下单用户',
    `order_info_id`               STRING COMMENT '订单ID',
    `product_group_id`            STRING COMMENT '套餐ID',
    `product_sku_id`              STRING COMMENT '菜品ID',
    `shop_id`                     STRING COMMENT '下单店铺',
    `promotion_id`                STRING COMMENT '关联优惠记录'
) COMMENT '互动域评价事务事实表'
    PARTITIONED BY (`dt` STRING COMMENT '分区')
    STORED AS ORC
    LOCATION '/warehouse/fast_food/dwd/dwd_interaction_comment_inc'
    TBLPROPERTIES ('orc.compress' = 'snappy');