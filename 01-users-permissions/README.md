# 01-users-permissions: 用户、组、权限、sudo、SSH

本节目标：理解 Linux 权限模型，并能为服务创建最小权限运行用户。

## 1. 查看用户和组

```bash
whoami
id
groups
getent passwd | tail
getent group sudo
```

关键文件：

```bash
sudo less /etc/passwd
sudo less /etc/group
sudo less /etc/sudoers
```

不要直接编辑 `/etc/sudoers`，使用：

```bash
sudo visudo
```

## 2. 创建实验用户

```bash
sudo useradd -m -s /bin/bash appuser
sudo passwd appuser
id appuser
ls -ld /home/appuser
```

删除实验用户的回滚命令：

```bash
sudo userdel -r appuser
```

## 3. 文件权限练习

```bash
mkdir -p /tmp/linux-perm-lab
cd /tmp/linux-perm-lab
echo "secret" > secret.txt
ls -l
chmod 600 secret.txt
ls -l
chmod 644 secret.txt
ls -l
```

理解权限位：

- `r`：读
- `w`：写
- `x`：执行或进入目录
- 三组权限分别对应 owner、group、others

## 4. owner 和 group

```bash
sudo chown appuser:appuser /tmp/linux-perm-lab/secret.txt
ls -l /tmp/linux-perm-lab/secret.txt
sudo -u appuser cat /tmp/linux-perm-lab/secret.txt
```

## 5. SSH 权限

SSH 私钥权限过宽会被拒绝：

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

排查 SSH 登录：

```bash
sudo journalctl -u ssh -n 50 --no-pager
sudo tail -n 50 /var/log/auth.log
```

## 面试案例

问题：为什么线上服务不建议用 root 运行？

回答方向：

> root 权限过大，一旦服务进程被利用，攻击者可以修改系统级文件。更好的做法是创建专用用户，例如 `appuser`，只授予访问应用目录和日志目录的权限，服务通过 systemd 以该用户启动。

