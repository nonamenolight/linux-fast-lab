# linux-fast-lab

面向 DevOps/SRE 求职的 Linux 实操实验。默认运行环境是一台云服务器，而不是本地电脑。

目标不是背命令，而是把 Linux 作为线上系统的运行底座来理解：用户、权限、进程、服务、日志、网络、磁盘、自动化和故障排查。

## 建议环境

- Ubuntu 22.04/24.04 LTS 或 Debian 12 云服务器
- 普通用户可 SSH 登录，并具备 `sudo` 权限
- 至少 1 核 1G 内存，10G 磁盘
- 安全组放行 SSH 端口，实验 Web 服务可临时放行 `8080`

CentOS/RHEL 也可以做大部分练习，但包管理、防火墙、日志路径可能不同。本文档优先使用 Ubuntu/Debian 命令。

## 使用方式

在云服务器上执行：

```bash
git clone <your-repo-url>
cd linux-fast-lab
```

如果没有仓库，也可以把本目录打包上传到服务器：

```bash
tar czf linux-fast-lab.tar.gz linux-fast-lab
scp linux-fast-lab.tar.gz user@server:/tmp/
ssh user@server
cd /tmp && tar xzf linux-fast-lab.tar.gz
cd linux-fast-lab
```

## 学习路径

1. `00-setup`：服务器基线检查和常用工具
2. `01-users-permissions`：用户、组、权限、sudo、SSH
3. `02-process-service`：进程、端口、systemd 服务
4. `03-logs`：日志查看、journalctl、logrotate
5. `04-network`：网络定位、端口连通性、防火墙
6. `05-disk-filesystem`：磁盘、inode、目录排查
7. `06-shell-automation`：Shell 自动化巡检脚本
8. `07-troubleshooting`：SRE 面试常见故障演练
9. `self-paced-guide`：5 天速成路线

## 面试产出

完成后，你应该可以讲清楚一个完整案例：

> 我在云服务器上部署了一个 systemd 管理的 demo 服务，配置了独立运行用户、日志轮转、健康检查脚本和基础巡检脚本，并能通过 `ss`、`journalctl`、`top`、`df`、`du`、`curl` 等命令定位端口、进程、日志、磁盘和网络问题。

## 安全提醒

- 不要在生产服务器上直接做破坏性实验。
- 涉及用户、sudo、防火墙、systemd 的命令，先读 README 再执行。
- 所有脚本建议先 `bash -n script.sh` 检查语法，再执行。

