# Linux DevOps/SRE 5 天速成路线

## Day 1: 服务器基线和权限

完成：

- `00-setup`
- `01-users-permissions`

必须会说：

- `df -h` 和 `df -ih` 的区别
- 为什么服务不应该用 root 运行
- SSH 权限错误如何排查

## Day 2: 进程、端口、systemd

完成：

- `02-process-service`

必须会说：

- 如何判断服务是否启动
- 如何判断端口是否监听
- systemd 的 `start`、`stop`、`restart`、`enable`、`status`

## Day 3: 日志和网络

完成：

- `03-logs`
- `04-network`

必须会说：

- `journalctl -u` 如何定位服务日志
- 本机通公网不通时怎么排查
- 防火墙和云安全组的区别

## Day 4: 磁盘和自动化

完成：

- `05-disk-filesystem`
- `06-shell-automation`

必须会说：

- 磁盘满如何定位
- 删除文件后空间为什么可能不释放
- Shell 巡检脚本包含哪些检查项

## Day 5: 综合排障复盘

完成：

- `07-troubleshooting`

用自己的话讲一个完整案例：

> 我部署了一个 demo API，用 systemd 管理，配置独立用户运行。服务访问异常时，我会先看 `systemctl status` 和 `journalctl`，再用 `ss` 看端口，用 `curl` 做本地和公网访问验证。如果是资源问题，会检查 CPU、内存、磁盘和 inode。最后通过重启服务、修复配置、清理磁盘或调整安全组恢复。

