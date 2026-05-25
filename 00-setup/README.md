# 00-setup: 云服务器基线检查

本节目标：熟悉一台 Linux 云服务器的基础状态，建立“登录后先看什么”的习惯。

## 1. 基础信息

```bash
hostnamectl
uname -a
cat /etc/os-release
whoami
id
uptime
date
```

你需要能回答：

- 这台机器是什么发行版？(hostnamectl)(cat /etc/os-release)
- 内核版本是什么？(uname -a)
- 当前用户是谁(whoami)，属于哪些组？(id)
- 机器启动了多久，负载高不高？(uptime)

## 2. 资源概览

```bash
free -h
df -h
df -ih
lsblk
top
```

重点概念：

- `free -h` 看内存和 swap
- `df -h` 看磁盘空间
- `df -ih` 看 inode
- `lsblk` 看块设备和挂载点
- `top` 看 CPU、内存、进程

## 3. 安装常用工具

Ubuntu/Debian:

```bash
sudo apt update
sudo apt install -y curl wget vim git jq tree htop net-tools dnsutils lsof
```

CentOS/RHEL:

```bash
sudo dnf install -y curl wget vim git jq tree htop net-tools bind-utils lsof
```

## 4. 执行检查脚本

```bash
bash 00-setup/check.sh
```

面试表达：

> 我登录服务器后，会先确认系统版本、用户权限、负载、内存、磁盘、inode、监听端口和 systemd 失败服务，快速判断机器是否处于健康状态。

