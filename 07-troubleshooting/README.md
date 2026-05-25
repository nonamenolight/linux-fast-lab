# 07-troubleshooting: SRE 常见故障演练

本节目标：用真实命令演练面试中最常见的 Linux 故障排查题。

## 场景 1：服务无法访问

现象：

```bash
curl http://127.0.0.1:8080/health
```

排查顺序：

```bash
systemctl status linux-fast-lab-demo --no-pager
journalctl -u linux-fast-lab-demo -n 100 --no-pager
ss -lntp | grep 8080
ps aux | grep app.py
```

可能原因：

- 服务没有启动
- 端口被占用
- 应用启动报错
- 只监听了 `127.0.0.1`
- 防火墙或安全组没放行

## 场景 2：CPU 很高

```bash
top
ps -eo pid,ppid,cmd,%cpu,%mem --sort=-%cpu | head
pidstat 1 5
```

如果没有 `pidstat`：

```bash
sudo apt install -y sysstat
```

## 场景 3：内存很高

```bash
free -h
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head
cat /proc/meminfo | head
```

注意 Linux 会使用空闲内存做 buff/cache，不要只看 `used`。

## 场景 4：磁盘满

```bash
df -h
df -ih
sudo du -xh --max-depth=1 / | sort -h
sudo lsof | grep deleted
```

## 场景 5：SSH 登录失败

```bash
sudo systemctl status ssh --no-pager
sudo journalctl -u ssh -n 100 --no-pager
sudo tail -n 100 /var/log/auth.log
ls -ld ~/.ssh
ls -l ~/.ssh/authorized_keys
```

## 面试回答模板

线上故障排查可以按这个结构表达：

1. 先确认影响范围：单机还是多机，内网还是公网，所有接口还是部分接口。
2. 再看服务状态：`systemctl status`、`journalctl`、应用日志。
3. 再看资源：CPU、内存、磁盘、inode。
4. 再看网络：监听端口、防火墙、安全组、DNS、连通性。
5. 最后恢复服务：重启、回滚、扩容、清理磁盘或修复配置，并补充监控告警。

