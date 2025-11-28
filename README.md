# sysbench_sample

#### oltp_read_only

core opration to prepare data and run oltp_read_only benchmark.

```
sysbench --mysql-user='root' --mysql-db='test' --mysql-host='127.0.0.1' --mysql-port='3306' --tables='16'  --table-size='10000' --range-size='5' --db-ps-mode='disable' --skip-trx='on' --mysql-ignore-errors='all' --threads=1 oltp_read_only prepare
```

```
sysbench --mysql-user='root' --mysql-db='test' --mysql-host='127.0.0.1' --mysql-port='3306' --tables='16'  --table-size='10000' --range-size='5' --db-ps-mode='disable' --skip-trx='on' --mysql-ignore-errors='all' --time='10' --report-interval='1' --histogram='on' --threads=1 oltp_read_only run
```

full operations to automatically set --threads to get the throughput of mysql server, and produce a plot.

```
cd oltp_read_only
./sysbench_prepare.sh
./sysbench_script.sh
python3 ./plot_results.py
```

sample result:

![throughput_vs_concurrency](./oltp_read_only/throughput_vs_concurrency.png)