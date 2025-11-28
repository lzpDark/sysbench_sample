
import pandas as pd
import matplotlib.pyplot as plt

# 假设结果文件名为 sysbench_tps_results.csv
FILE_NAME = 'sysbench_tps_results.csv'

try:
    # 读取数据
    df = pd.read_csv(FILE_NAME)

    # 绘制图表
    plt.figure(figsize=(10, 6))
    
    # 绘制 TPS/QPS 曲线
    plt.plot(df['threads'], df['tps'], marker='o', linestyle='-', color='b')
    
    # 标记图表峰值
    max_tps = df['tps'].max()
    max_threads = df.loc[df['tps'].idxmax(), 'threads']
    plt.annotate(f'Peak: {max_tps:.2f} TPS @ {max_threads} Threads', 
                 xy=(max_threads, max_tps), 
                 xytext=(max_threads - 10, max_tps * 0.9),
                 arrowprops=dict(facecolor='red', shrink=0.05))

    # 设置标题和标签
    plt.title('Database Throughput (TPS) vs. Concurrency (Threads)', fontsize=16)
    plt.xlabel('Concurrency (Threads)', fontsize=12)
    plt.ylabel('Throughput (Transactions per Second - TPS)', fontsize=12)
    
    # 添加网格线
    plt.grid(True, linestyle='--', alpha=0.7)
    
    # 设置 x 轴刻度，使其只显示测试过的线程数
    plt.xticks(df['threads'])
   

    # 可选：保存图片
    plt.savefig('throughput_vs_concurrency.png')
 
    # 显示图表
    plt.tight_layout()
    plt.show()
    

except FileNotFoundError:
    print(f"Error: The results file '{FILE_NAME}' was not found. Please run the shell script first.")
except Exception as e:
    print(f"An error occurred during plotting: {e}")
