-- 9.1 交易域下单事务事实表
-- 9.1.1 首日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dwd_trade_order_detail_inc
    partition (dt)
select detail.id,
       order_time,
       order_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id,
       order_date
from (select data.id,
             data.create_time                            order_time,
             date_format(data.create_time, 'yyyy-MM-dd') order_date,
             data.amount                                 split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') detail
         left join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ods_order_info_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-14') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-14') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-14') group_info
                   on detail.product_group_id = group_info.id;

-- 9.1.2 每日装载
insert overwrite table dwd_trade_order_detail_inc
    partition (dt = '2023-06-15')
select detail.id,
       order_time,
       order_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * (sku_original_price / group_original_price))  split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (sku_original_price / group_original_price) *
          (reduce_amount * split_orginal_amount / original_amount))            split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (sku_original_price / group_original_price) *
          (actual_amount * split_orginal_amount / original_amount))            split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)         split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)              split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)              split_group_actual_amount,
       sku_num,
       customer_id,
       order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id, sku_info.id) product_sku_id,
       shop_id,
       promotion_id
from (select data.id,
             data.create_time                            order_time,
             date_format(data.create_time, 'yyyy-MM-dd') order_date,
             data.amount                                 split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-15'
        and type = 'insert') detail
         left join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ods_order_info_inc
      where dt = '2023-06-15'
        and type = 'insert') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-15') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-15') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-15') group_info
                   on detail.product_group_id = group_info.id;

-- 9.2 交易域支付成功事务事实表
-- 9.2.1 首日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dwd_trade_pay_suc_detail_inc
    partition (dt)
select detail.id,
       pay_suc_time,
       pay_suc_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id,
       pay_suc_date
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ods_order_info_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status <> '1') info
     on detail.order_info_id = info.id
         join
     (select data.create_time                            pay_suc_time,
             date_format(data.create_time, 'yyyy-MM-dd') pay_suc_date,
             data.order_info_id
      from ods_order_status_log_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status = '2') log
     on detail.order_info_id = log.order_info_id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-14') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-14') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-14') group_info
                   on detail.product_group_id = group_info.id;

-- 9.2.2 每日装载
insert overwrite table dwd_trade_pay_suc_detail_inc
    partition (dt = '2023-06-15')
select detail.id,
       pay_suc_time,
       pay_suc_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt >= date_add('2023-06-15', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('2023-06-15', -1)
     ) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            pay_suc_time,
             date_format(data.update_time, 'yyyy-MM-dd') pay_suc_date
      from ods_order_info_inc
      where dt = '2023-06-15'
        and type = 'update'
        and data.status = '2') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-15') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-15') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-15') group_info
                   on detail.product_group_id = group_info.id;

-- 9.3 交易域退单事务事实表
-- 9.3.1 首日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dwd_trade_refund_detail_inc
    partition (dt)
select detail.id,
       refund_time,
       refund_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id,
       refund_date
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ods_order_info_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and (data.status = '5' or
             data.status = '6')) info
     on detail.order_info_id = info.id
         join
     (select data.create_time                            refund_time,
             date_format(data.create_time, 'yyyy-MM-dd') refund_date,
             data.order_info_id
      from ods_order_status_log_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status = '5') log
     on detail.order_info_id = log.order_info_id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-14') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-14') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-14') group_info
                   on detail.product_group_id = group_info.id;

-- 9.3.2 每日装载
insert overwrite table dwd_trade_refund_detail_inc
    partition (dt = '2023-06-15')
select detail.id,
       refund_time,
       refund_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt >= date_add('2023-06-15', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('2023-06-15', -1)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            refund_time,
             date_format(data.update_time, 'yyyy-MM-dd') refund_date
      from ods_order_info_inc
      where dt = '2023-06-15'
        and type = 'update'
        and data.status = '5') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-15') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-15') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-15') group_info
                   on detail.product_group_id = group_info.id;

-- 9.4 交易域退款成功事务事实表
-- 9.4.1 首日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dwd_trade_refund_payment_inc
    partition (dt)
select detail.id,
       refund_pay_suc_time,
       refund_pay_suc_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id,
       refund_pay_suc_date
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ods_order_info_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status = '6') info
     on detail.order_info_id = info.id
         join
     (select data.create_time                            refund_pay_suc_time,
             date_format(data.create_time, 'yyyy-MM-dd') refund_pay_suc_date,
             data.order_info_id
      from ods_order_status_log_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status = '6') log
     on detail.order_info_id = log.order_info_id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-14') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-14') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-14') group_info
                   on detail.product_group_id = group_info.id;

-- 9.4.2 每日装载
insert overwrite table dwd_trade_refund_payment_inc
    partition (dt = '2023-06-15')
select detail.id,
       refund_pay_suc_time,
       refund_pay_suc_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt >= date_add('2023-06-15', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('2023-06-15', -1)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            refund_pay_suc_time,
             date_format(data.update_time, 'yyyy-MM-dd') refund_pay_suc_date
      from ods_order_info_inc
      where dt = '2023-06-15'
        and type = 'update'
        and data.status = '6') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-15') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-15') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-15') group_info
                   on detail.product_group_id = group_info.id;

-- 9.5 互动域评价事务事实表
-- 9.5.1 首日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dwd_interaction_comment_inc
    partition (dt)
select detail.id,
       comment_time,
       comment_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       rating,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id,
       comment_date
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert') detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.rating
      from ods_order_info_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and (data.status = '4'
          or data.status = '5'
          or data.status = '6')) info
     on detail.order_info_id = info.id
         join
     (select data.create_time                            comment_time,
             date_format(data.create_time, 'yyyy-MM-dd') comment_date,
             data.order_info_id
      from ods_order_status_log_inc
      where dt = '2023-06-14'
        and type = 'bootstrap-insert'
        and data.status = '4') log
     on detail.order_info_id = log.order_info_id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-14') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-14') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-14') group_info
                   on detail.product_group_id = group_info.id;

-- 9.5.2 每日装载
insert overwrite table dwd_interaction_comment_inc
    partition (dt = '2023-06-15')
select detail.id,
       comment_time,
       comment_date,
       if(detail.product_group_id is null, split_orginal_amount,
          split_orginal_amount * sku_original_price / group_original_price) split_orginal_amount,
       if(detail.product_group_id is null, reduce_amount * split_orginal_amount / original_amount,
          (reduce_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_reduce_amount,
       if(detail.product_group_id is null, actual_amount * split_orginal_amount / original_amount,
          (actual_amount * split_orginal_amount / original_amount) *
          (sku_original_price / group_original_price))                      split_actual_amount,
       if(detail.product_group_id is null, null, split_orginal_amount)      split_group_orginal_amount,
       if(detail.product_group_id is null, null,
          reduce_amount * split_orginal_amount / original_amount)           split_group_reduce_amount,
       if(detail.product_group_id is null, null,
          actual_amount * split_orginal_amount / original_amount)           split_group_actual_amount,
       rating,
       sku_num,
       customer_id,
       detail.order_info_id,
       detail.product_group_id,
       if(detail.product_group_id is null, detail.product_sku_id,
          sku_info.id)                                                      product_sku_id,
       shop_id,
       promotion_id
from (select data.id,
             data.amount split_orginal_amount,
             data.sku_num,
             data.customer_id,
             data.order_info_id,
             data.product_group_id,
             data.product_sku_id,
             data.shop_id
      from ods_order_detail_inc
      where dt >= date_add('2023-06-15', -3)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('2023-06-15', -3)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            comment_time,
             date_format(data.update_time, 'yyyy-MM-dd') comment_date,
             data.rating
      from ods_order_info_inc
      where dt = '2023-06-15'
        and type = 'update'
        and data.status = '4') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ods_product_group_sku_full
                    where dt = '2023-06-15') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ods_product_sku_full
                    where dt = '2023-06-15') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ods_product_group_full
                    where dt = '2023-06-15') group_info
                   on detail.product_group_id = group_info.id;
