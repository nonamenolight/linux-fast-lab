# 06-shell-automation: Shell 自动化巡检

本节目标：把常用检查动作脚本化，形成 DevOps/SRE 日常巡检思路。

## 1. 脚本语法检查

```bash
bash -n 06-shell-automation/healthcheck.sh
```

## 2. 执行巡检

```bash
bash 06-shell-automation/healthcheck.sh
```

输出包括：

- 系统负载
- 内存使用率
- 磁盘使用率
- 关键服务状态
- 端口连通性

## 3. 只检查指定服务和端口

```bash
SERVICE_NAME=linux-fast-lab-demo PORT=8080 bash 06-shell-automation/healthcheck.sh
```

## 4. cron 定时执行

每 5 分钟巡检一次并写入日志：

```bash
crontab -e
```

添加：

```cron
*/5 * * * * SERVICE_NAME=linux-fast-lab-demo PORT=8080 bash /opt/linux-fast-lab/06-shell-automation/healthcheck.sh >> /var/log/linux-fast-lab-healthcheck.log 2>&1
```

## 面试案例

> 我写过简单巡检脚本，把负载、内存、磁盘、服务状态和端口检查聚合输出。后续可以接入 cron、Jenkins 或监控系统，作为轻量健康检查。

