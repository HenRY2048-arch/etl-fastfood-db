-- 8.1 顾客维度表
-- 8.1.2 装载语句
-- 1）首日装载
insert overwrite table dim_customer_zip
    partition (dt = '9999-12-31')
select data.id,
       concat(substr(data.phone_number, 0, 3), '*')              phone_number,
       concat(substr(data.username, length(data.username)), '*') username,
       '2023-06-14'                                              start_date,
       '9999-12-31'                                              end_date
from ods_customer_inc
where dt = '2023-06-14'
  and type = 'bootstrap-insert';

-- 2）每日装载
set hive.exec.dynamic.partition.mode=nonstrict;
insert overwrite table dim_customer_zip
    partition (dt)
select id,
       phone_number,
       username,
       start_date,
       if(rn = 1, end_date, date_add('2023-06-15', -1)) end_date,
       if(rn = 1, end_date, date_add('2023-06-15', -1)) dt
from (select id,
             phone_number,
             username,
             start_date,
             end_date,
             row_number() over (partition by id order by start_date desc) rn
      from (select id,
                   phone_number,
                   username,
                   start_date,
                   end_date
            from dim_customer_zip
            where dt = '9999-12-31'
            union all
            select id,
                   concat(substr(phone_number, 0, 3), '*')         phone_number,
                   concat(substr(username, length(username)), '*') username,
                   '2023-06-15'                                    start_date,
                   '9999-12-31'                                    end_date
            from (select data.id,
                         data.phone_number,
                         data.username,
                         row_number() over (partition by data.id order by ts desc) rk
                  from ods_customer_inc
                  where dt = '2023-06-15') t1
            where rk = 1) t2) t3;

-- 8.2 菜品维度表
-- 8.2.2 装载语句
insert overwrite table dim_product_sku_full
    partition (dt = '2023-06-14')
select sku.id,
       sku.name,
       sku.price,
       sku.product_category_id,
       category.description product_category_description,
       category.name        product_category_name,
       sku.product_spu_id,
       spu_full.product_spu_description,
       spu_full.product_spu_name,
       spu_full.product_spu_attr
from (select id,
             name,
             price,
             product_category_id,
             product_spu_id
      from ods_product_sku_full
      where dt = '2023-06-14') sku
         left join
     (select id,
             description,
             name
      from ods_product_category_full
      where dt = '2023-06-14') category
     on sku.product_category_id = category.id
         left join
     (select spu.product_spu_id,
             description product_spu_description,
             name        product_spu_name,
             collect_set(named_struct(
                     'product_spu_attr_id', product_spu_attr_id,
                     'product_spu_attr_name', product_spu_attr_name,
                     'attr_values', attr_values
                 ))      product_spu_attr
      from (select id product_spu_id,
                   description,
                   name
            from ods_product_spu_full
            where dt = '2023-06-14') spu
               left join
           (select spu_attr.product_spu_attr_id,
                   product_spu_attr_name,
                   product_spu_id,
                   collect_set(
                           named_struct('product_spu_attr_value_id', product_spu_attr_value_id,
                                        'product_spu_attr_value', product_spu_attr_value)
                       ) attr_values
            from (select id        product_spu_attr_id,
                         attr_name product_spu_attr_name,
                         product_spu_id
                  from ods_product_spu_attr_full
                  where dt = '2023-06-14') spu_attr
                     left join
                 (select id         product_spu_attr_value_id,
                         attr_value product_spu_attr_value,
                         product_spu_attr_id
                  from ods_product_spu_attr_value_full
                  where dt = '2023-06-14') spu_attr_value
                 on spu_attr.product_spu_attr_id = spu_attr_value.product_spu_attr_id
            group by spu_attr.product_spu_attr_id,
                     product_spu_attr_name,
                     product_spu_id) spu_attr_full
           on spu.product_spu_id = spu_attr_full.product_spu_id
      group by spu.product_spu_id,
               description,
               name) spu_full
     on sku.product_spu_id = spu_full.product_spu_id;

-- 8.3 套餐维度表
-- 8.3.2 装载语句
insert overwrite table dim_product_group_full
    partition (dt = '2023-06-14')
select id,
       name,
       original_price,
       price,
       collect_set(product_sku_id) product_sku_ids
from (select id,
             name,
             original_price,
             price
      from ods_product_group_full
      where dt = '2023-06-14') group_info
         left join
     (select product_group_id,
             product_sku_id
      from ods_product_group_sku_full
      where dt = '2023-06-14') group_sku
     on group_info.id = product_group_id
group by id,
         name,
         original_price,
         price;

-- 8.4 优惠活动维度表
-- 8.4.2 装载语句
insert overwrite table dim_promotion_full
    partition (dt = '2023-06-14')
select id,
       company_share,
       name,
       reduce_amount,
       threshold_amount
from ods_promotion_full
where dt = '2023-06-14';

-- 8.5 行政区划维度表
-- 8.5.2 装载语句
insert overwrite table dim_region_full
    partition (dt = '2023-06-14')
select id,
       level,
       name,
       superior_region,
       zip_code
from ods_region_full
where dt = '2023-06-14';

-- 8.6 店铺维度表
-- 8.6.2 装载语句
insert overwrite table dim_shop_full
    partition (dt = '2023-06-14')
select id,
       md5(name) name,
       concat(substr(phone_number, 0, 3), '*') phone_number,
       type,
       region_id
from ods_shop_full
where dt = '2023-06-14';