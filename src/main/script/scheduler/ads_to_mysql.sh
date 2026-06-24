#! /bin/bash
#ads_to_mysql.sh all/表名
#1、判断参数是否传入
if [ $# -lt 1 ]
then
	echo "必须传入all/表名..."
	exit
fi
#2、根据表名同步数据
case $1 in
"all")
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_city_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_direct_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_join_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_order_reduce_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_category_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_reduce_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_reduce_order_count_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_spu_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_spu_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_promotion_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_province_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_reduce_share_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_order_reduce_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_reduce_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_reduce_order_count_top10" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
	 python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_type_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_city_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_city_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_direct_shop_order_amount_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_direct_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_hour_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_join_shop_order_amount_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_join_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_order_reduce_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_order_reduce_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_category_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_category_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_group_comment_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_group_hour_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_group_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_group_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_sku_hour_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_hour_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_sku_reduce_amount_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_reduce_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_sku_reduce_order_count_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_reduce_order_count_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_sku_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_sku_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_spu_comment_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_spu_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_product_spu_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_product_spu_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_promotion_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_promotion_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_province_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_province_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_reduce_share_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_reduce_share_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_comment_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_comment_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_order_amount_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_order_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_order_reduce_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_order_reduce_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_reduce_amount_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_reduce_amount_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_reduce_order_count_top10")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_reduce_order_count_top10" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
"ads_shop_type_trade_stats")
    python /opt/module/datax/bin/datax.py -p"-DtableName=ads_shop_type_trade_stats" /opt/module/datax/job/hdfs_to_mysql.json
;;
*)
	echo "表名输入错误..."
;;
esac
