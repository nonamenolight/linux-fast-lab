# 02-process-service: 进程、端口、systemd 服务

本节目标：从手动启动一个 demo API，到交给 systemd 管理，掌握线上服务的基本运维方式。

## 1. 手动启动 demo API

在 `linux-fast-lab` 根目录执行：

```bash
python3 apps/demo-api/app.py
```

另开一个 SSH 窗口测试：

```bash
curl -s http://127.0.0.1:8080/health | jq
curl -s http://127.0.0.1:8080/env | jq
```

## 2. 查看进程和端口

```bash
ps aux | grep app.py
pgrep -af app.py
ss -lntp | grep 8080
lsof -i :8080
```

如果端口被占用：

```bash
sudo lsof -i :8080
sudo kill <pid>
```

优先使用正常停止方式，不要习惯性 `kill -9`。

## 3. 安装为 systemd 服务

先创建运行用户和应用目录：

```bash
sudo useradd -r -s /usr/sbin/nologin appuser || true
sudo mkdir -p /opt/linux-fast-lab
sudo cp -r apps /opt/linux-fast-lab/
sudo chown -R appuser:appuser /opt/linux-fast-lab
```

安装 service 文件：

```bash
sudo cp 02-process-service/linux-fast-lab-demo.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now linux-fast-lab-demo
```

查看状态：

```bash
systemctl status linux-fast-lab-demo --no-pager
curl -s http://127.0.0.1:8080/health | jq
```

## 4. 常用 systemd 命令

```bash
sudo systemctl start linux-fast-lab-demo
sudo systemctl stop linux-fast-lab-demo
sudo systemctl restart linux-fast-lab-demo
sudo systemctl status linux-fast-lab-demo --no-pager
sudo systemctl disable linux-fast-lab-demo
journalctl -u linux-fast-lab-demo -n 100 --no-pager
journalctl -u linux-fast-lab-demo -f
```

## 5. 回滚

```bash
sudo systemctl disable --now linux-fast-lab-demo
sudo rm -f /etc/systemd/system/linux-fast-lab-demo.service
sudo systemctl daemon-reload
sudo rm -rf /opt/linux-fast-lab
sudo userdel appuser
```

## 面试案例

> 我把一个 Python demo API 部署到 `/opt`，用独立用户运行，并通过 systemd 管理启动、停止、重启和开机自启。排查时用 `systemctl status` 看状态，用 `journalctl -u` 看日志，用 `ss` 或 `lsof` 确认端口监听。

