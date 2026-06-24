#!/bin/bash

APP=fast_food
# 如果是输入的日期按照取输入日期；如果没输入日期取当前时间的前一天
if [ -n "$2" ] ;then
    do_date=$2
else 
    do_date=`date -d "-1 day" +%F`
fi

dwd_trade_order_detail_inc="
insert overwrite table ${APP}.dwd_trade_order_detail_inc
    partition (dt = '$do_date')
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
      from ${APP}.ods_order_detail_inc
      where dt = '$do_date'
        and type = 'insert') detail
         left join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount
      from ${APP}.ods_order_info_inc
      where dt = '$do_date'
        and type = 'insert') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ${APP}.ods_product_group_sku_full
                    where dt = '$do_date') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ${APP}.ods_product_sku_full
                    where dt = '$do_date') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ${APP}.ods_product_group_full
                    where dt = '$do_date') group_info
                   on detail.product_group_id = group_info.id;
"

dwd_trade_pay_suc_detail_inc="
insert overwrite table ${APP}.dwd_trade_pay_suc_detail_inc
    partition (dt = '$do_date')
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
      from ${APP}.ods_order_detail_inc
      where dt >= date_add('$do_date', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('$do_date', -1)
     ) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            pay_suc_time,
             date_format(data.update_time, 'yyyy-MM-dd') pay_suc_date
      from ${APP}.ods_order_info_inc
      where dt = '$do_date'
        and type = 'update'
        and data.status = '2') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ${APP}.ods_product_group_sku_full
                    where dt = '$do_date') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ${APP}.ods_product_sku_full
                    where dt = '$do_date') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ${APP}.ods_product_group_full
                    where dt = '$do_date') group_info
                   on detail.product_group_id = group_info.id;
"

dwd_trade_refund_detail_inc="
insert overwrite table ${APP}.dwd_trade_refund_detail_inc
    partition (dt = '$do_date')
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
      from ${APP}.ods_order_detail_inc
      where dt >= date_add('$do_date', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('$do_date', -1)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            refund_time,
             date_format(data.update_time, 'yyyy-MM-dd') refund_date
      from ${APP}.ods_order_info_inc
      where dt = '$do_date'
        and type = 'update'
        and data.status = '5') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ${APP}.ods_product_group_sku_full
                    where dt = '$do_date') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ${APP}.ods_product_sku_full
                    where dt = '$do_date') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ${APP}.ods_product_group_full
                    where dt = '$do_date') group_info
                   on detail.product_group_id = group_info.id;
"

dwd_trade_refund_payment_inc="
insert overwrite table ${APP}.dwd_trade_refund_payment_inc
    partition (dt = '$do_date')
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
      from ${APP}.ods_order_detail_inc
      where dt >= date_add('$do_date', -1)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('$do_date', -1)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            refund_pay_suc_time,
             date_format(data.update_time, 'yyyy-MM-dd') refund_pay_suc_date
      from ${APP}.ods_order_info_inc
      where dt = '$do_date'
        and type = 'update'
        and data.status = '6') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ${APP}.ods_product_group_sku_full
                    where dt = '$do_date') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ${APP}.ods_product_sku_full
                    where dt = '$do_date') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ${APP}.ods_product_group_full
                    where dt = '$do_date') group_info
                   on detail.product_group_id = group_info.id;
"

dwd_interaction_comment_inc="
insert overwrite table ${APP}.dwd_interaction_comment_inc
    partition (dt = '$do_date')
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
      from ${APP}.ods_order_detail_inc
      where dt >= date_add('$do_date', -3)
        and (type = 'insert' or type = 'bootstrap-insert')
        and date_format(data.create_time, 'yyyy-MM-dd') >= date_add('$do_date', -3)) detail
         join
     (select data.id,
             data.promotion_id,
             data.original_amount,
             data.reduce_amount,
             data.actual_amount,
             data.update_time                            comment_time,
             date_format(data.update_time, 'yyyy-MM-dd') comment_date,
             data.rating
      from ${APP}.ods_order_info_inc
      where dt = '$do_date'
        and type = 'update'
        and data.status = '4') info
     on detail.order_info_id = info.id
         left join (select product_group_id,
                           product_sku_id
                    from ${APP}.ods_product_group_sku_full
                    where dt = '$do_date') group_sku
                   on detail.product_group_id = group_sku.product_group_id
         left join (select id,
                           price sku_original_price
                    from ${APP}.ods_product_sku_full
                    where dt = '$do_date') sku_info
                   on group_sku.product_sku_id = sku_info.id
         left join (select id,
                           original_price group_original_price
                    from ${APP}.ods_product_group_full
                    where dt = '$do_date') group_info
                   on detail.product_group_id = group_info.id;
"

case $1 in
dwd_trade_order_detail_inc | dwd_trade_pay_suc_detail_inc | dwd_trade_refund_detail_inc | dwd_trade_refund_payment_inc | dwd_interaction_comment_inc)
    hive -e "${!1}"
    ;;
"all" )
    hive -e "$dwd_trade_order_detail_inc$dwd_trade_pay_suc_detail_inc$dwd_trade_refund_detail_inc$dwd_trade_refund_payment_inc$dwd_interaction_comment_inc"
    ;;
esac