# 🍔 快餐连锁离线数据仓库

![Java](https://img.shields.io/badge/Java-8-007396?logo=openjdk)
![Maven](https://img.shields.io/badge/Maven-3.x-C71A36?logo=apachemaven)
![Hadoop](https://img.shields.io/badge/Hadoop-3.x-66CCFF?logo=apachehadoop)
![Hive](https://img.shields.io/badge/Hive-3.x-FDEE21?logo=apachehive)
![Kafka](https://img.shields.io/badge/Kafka-2.x-231F20?logo=apachekafka)
![Flume](https://img.shields.io/badge/Flume-1.10.1-0D8ECF)
![DataX](https://img.shields.io/badge/DataX-Alibaba-FF6A00)
![License](https://img.shields.io/badge/license-MIT-green)

> 📚 一个面向快餐连锁业务场景的**离线数据仓库**项目，采用经典分层架构（ODS → DIM → DWD → DWS → ADS），覆盖店铺、商品、订单、支付、客户等核心主题域。

---

## 📖 目录

- [技术栈](#技术栈)
- [快速开始](#快速开始)
- [核心特性](#核心特性)
- [业务数据域](#业务数据域)
- [部署拓扑](#部署拓扑)
- [许可证](#许可证)

---

## 🛠️ 技术栈

| 组件 | 用途 | 说明 |
|------|------|------|
| **Java 8 + Maven** | Flume Interceptor 开发 | 自定义 Maxwell 消息解析 |
| **Maxwell** | MySQL CDC 增量采集 | binlog → JSON → Kafka |
| **Kafka** | 消息中间件 | 承接 Maxwell 增量流 |
| **Flume 1.10.1** | 日志采集 Agent | Kafka → HDFS，含自定义 Interceptor |
| **DataX** | 全量离线同步 | MySQL → HDFS（全量表） |
| **Hadoop HDFS** | 分布式存储 | 原始数据 & 数仓底层存储 |
| **Hive** | 数仓查询引擎 | 分层建表 + ETL 加工 |
| **Shell** | 调度编排 | 每日增量/全量任务调度 |

---

## ⚡ 快速开始

### 环境要求

- JDK 8
- Maven 3.x
- Hadoop 3.x + Hive 3.x（集群模式）
- Kafka 2.x
- Flume 1.10.1
- Maxwell（CDC 同步工具）
- DataX（阿里开源同步工具）
- MySQL 5.7+（业务数据库）

### 首次部署

```bash
# 1. 编译 Flume 拦截器 JAR
mvn clean package -DskipTests

# 2. 将 JAR 部署到 Flume lib 目录
cp target/fast_food-1.0-SNAPSHOT-jar-with-dependencies.jar $FLUME_HOME/lib/

# 3. Hive 建表（按层级顺序执行）
hive -f src/main/script/create/create_ods.sql
hive -f src/main/script/create/create_dim.sql
hive -f src/main/script/create/create_dwd.sql
hive -f src/main/script/create/create_dws.sql
hive -f src/main/script/create/create_ads.sql

# 4. 全量初始化
bash fast_food_mysql_to_hdfs_full.sh all 2024-06-01
bash fast_food_hdfs_to_ods.sh all 2024-06-01
bash fast_food_ods_to_dim_init.sh 2024-06-01
bash fast_food_ods_to_dwd_init.sh 2024-06-01
bash fast_food_dwd_to_dws_1d_init.sh 2024-06-01

# 5. 启动增量采集
bash fast_food_mysql_to_kafka_inc_init.sh start   # Maxwell
bash fast_food_f1.sh start                         # Flume
```

### 日常调度

```bash
# 每日依次执行（可接入 DolphinScheduler / Azkaban）
bash fast_food_hdfs_to_ods.sh all          # HDFS → ODS
bash fast_food_ods_to_dim.sh all           # ODS → DIM
bash fast_food_ods_to_dwd.sh all           # ODS → DWD
bash fast_food_dwd_to_dws_1d.sh all        # DWD → DWS (1d)
bash fast_food_dws_1d_to_dws_nd.sh all     # DWS 1d → nd
bash fast_food_dws_to_ads.sh all           # DWS → ADS
bash ads_to_mysql.sh all                   # ADS → MySQL (BI)
```

---

## ✨ 核心特性

### 🔌 自定义 Flume 拦截器

`TimestampAndTableNameInterceptor` — 处理 Maxwell CDC 输出的 JSON 消息：

- **时间戳转换**：Maxwell `ts` 字段（秒）→ Flume HDFS Sink 所需毫秒级时间戳
- **表名提取**：从 JSON 中提取 `table` 字段写入 Event Header，按表名分目录落盘
- **零依赖侵入**：纯 Java 8 + fastjson，打包为 fat JAR 直接放入 Flume `lib/`

### 📊 五层数仓架构

| 层级 | 职责 | 典型表数 |
|------|------|----------|
| **ODS** | 原始数据镜像，保持与源库一致 | 15 张（10 全量 + 5 增量） |
| **DIM** | 维度建模，拉链表 + 全量快照 | 店铺、地区、活动、商品类目等 |
| **DWD** | 事务事实宽表，关联维度退化 | 订单明细、支付成功、退款 |
| **DWS** | 轻度汇总，日/累计两级窗口 | 店铺订单 1d / nd 汇总 |
| **ADS** | 面向 BI 的应用报表 | 店铺交易统计等 |

### 🔄 全量 + 增量双通道

- **全量表**（店铺/商品/地区/活动）：DataX 每日全量同步，幂等可重跑
- **增量表**（订单/支付/客户）：Maxwell CDC 实时 binlog → Kafka → Flume → HDFS

### 🛡️ 幂等设计

所有调度脚本均内置路径存在性校验，支持安全重跑：

```bash
hadoop fs -test -e $path
if [[ $? -eq 0 ]]; then
    # 路径存在，执行覆盖
else
    echo "跳过"
fi
```

---

## 📦 业务数据域

| 主题域 | 全量表 | 增量表 | 说明 |
|--------|--------|--------|------|
| **店铺** | `ods_shop_full` | — | 直营/加盟、联系方式 |
| **地区** | `ods_region_full` | — | 省/市级行政区划 |
| **商品** | `ods_product_spu/sku/attr/group/category_full` | — | SPU-SKU-类目体系 |
| **活动** | `ods_promotion_full` | — | 满减优惠规则 |
| **客户** | — | `ods_customer_inc` | 注册用户信息 |
| **订单** | — | `ods_order_info/detail/status_log_inc` | 订单主表 + 明细 + 状态流水 |
| **支付** | — | `ods_payment_inc` | 支付流水 |

---

## 🖥️ 部署拓扑

| 主机 | 角色 |
|------|------|
| **hadoop102** | NameNode / HiveServer2 / DataX 调度节点 |
| **hadoop103** | DataNode / Kafka Broker |
| **hadoop104** | DataNode / Flume Agent |

---

## 📄 许可证

MIT © 2026 — 详见 [LICENSE](LICENSE)

---

> 💡 **学习要点**：本项目涵盖离线数仓全链路——从业务库 CDC 采集、自定义 Flume 拦截器开发、分层 ETL 加工，到最终 BI 报表输出，适合作为离线数仓入门到实践的参考工程。
