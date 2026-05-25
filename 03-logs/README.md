# 03-logs: 日志查看和轮转

本节目标：掌握线上排查最常用的日志命令，并理解日志轮转的意义。

## 1. systemd 日志

```bash
journalctl -u linux-fast-lab-demo -n 50 --no-pager
journalctl -u linux-fast-lab-demo -f
journalctl -u linux-fast-lab-demo --since "10 minutes ago" --no-pager
journalctl -p warning -n 50 --no-pager
```

常见参数：

- `-u`：指定服务
- `-n`：最近 N 行
- `-f`：持续跟随
- `--since`：指定时间范围
- `-p`：指定日志级别

## 2. 文件日志

```bash
sudo tail -n 100 /var/log/syslog
sudo tail -f /var/log/syslog
sudo grep -i error /var/log/syslog
sudo less /var/log/syslog
```

Ubuntu 常见日志：

- `/var/log/syslog`
- `/var/log/auth.log`
- `/var/log/kern.log`

## 3. logrotate 概念

日志如果不轮转，磁盘会被写满。查看系统已有配置：

```bash
ls /etc/logrotate.d/
cat /etc/logrotate.conf
```

本实验提供一个示例配置：

```bash
cat 03-logs/linux-fast-lab-demo.logrotate
```

测试配置语法：

```bash
sudo logrotate -d 03-logs/linux-fast-lab-demo.logrotate
```

`-d` 是 dry-run，不会真正轮转。

## 面试案例

> 服务异常时，我会先看 `systemctl status`，再用 `journalctl -u 服务名 --since` 缩小时间范围。如果是文件日志，会用 `tail -f`、`grep`、`less` 定位错误，并确认 logrotate 是否配置，避免日志撑满磁盘。

