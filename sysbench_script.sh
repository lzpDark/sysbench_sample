#!/bin/bash

# 定义测试参数的范围
START_THREADS=5
MAX_THREADS=32
STEP_THREADS=5 # 每次增加的线程数

# Sysbench 基础命令参数
BASE_CMD="sysbench \
--mysql-db='test' \
--mysql-host='127.0.0.1' \
--mysql-port='3306' \
--mysql-user='root' \
--tables='16' \
--table-size='10000' \
--range-size='5' \
--db-ps-mode='disable' \
--skip-trx='on' \
--mysql-ignore-errors='all' \
--time='10' \
--report-interval='0' \
"

# 结果文件
RESULTS_FILE="sysbench_tps_results.csv"

# 写入CSV文件头
echo "threads,tps" > $RESULTS_FILE

echo "--- 🚀 Starting Sysbench Concurrency Test ---"

# 循环执行测试
for THREADS in $(seq $START_THREADS $STEP_THREADS $MAX_THREADS); do
    echo "--- Testing with $THREADS threads ---"
    
    # 完整的Sysbench命令
    FULL_CMD="$BASE_CMD --threads=$THREADS oltp_read_only run"

    # 执行命令并提取结果：
    # 1. 运行 sysbench
    # 2. grep 'transactions:' 找到包含结果的行
    # 3. awk '{print $3}' 提取第三列（通常是 TPS 值，根据您的 sysbench 版本可能需要调整）
    # 4. sed 's/.$//' 去掉末尾的括号 (如果存在)
    
    # **注意：请根据您实际的 sysbench 输出调整这里的提取逻辑**
    # 推荐使用 grep 'queries:' 找到 'queries per second' 所在的行，提取 QPS。
    
    # 以下是一个更健壮的提取 TPS/QPS 的示例 (针对 modern sysbench 1.x)
    # 它查找总计的 'transactions:' 行，提取 transactions/sec 的值
    
    # Run sysbench and capture the total transactions per second (tps) from the final summary.
    TPS=$(eval $FULL_CMD | grep 'transactions:' | awk '{print $3}' | tr -d '()' | head -n 1)

    # 如果 TPS 为空，则记录一个错误值，避免脚本中断
    if [ -z "$TPS" ]; then
        TPS=0
    fi
    
    # 记录结果到 CSV 文件
    echo "$THREADS,$TPS" >> $RESULTS_FILE
    echo "Result: $THREADS threads -> $TPS TPS"
    
    # 可选：短暂暂停，让系统冷却
    sleep 5
done

echo "--- ✅ Testing Complete. Results saved to $RESULTS_FILE ---"
