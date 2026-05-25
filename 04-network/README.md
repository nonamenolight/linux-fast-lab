# 04-network: 网络和端口排查

本节目标：掌握云服务器上最常见的网络定位动作。

## 1. IP、路由、DNS

```bash
ip addr
ip route
resolvectl status
cat /etc/resolv.conf
```

DNS 测试：

```bash
dig example.com
nslookup example.com
```

## 2. 端口监听和访问

```bash
ss -lntup
ss -lntp | grep 8080
curl -v http://127.0.0.1:8080/health
curl -v http://<server-public-ip>:8080/health
```

如果本机能访问，公网不能访问，按顺序检查：

1. 应用是否监听 `0.0.0.0`，而不是只监听 `127.0.0.1`
2. 服务器防火墙是否放行
3. 云厂商安全组是否放行
4. 服务商是否有额外访问控制

## 3. 防火墙

Ubuntu 常见 `ufw`：

```bash
sudo ufw status verbose
sudo ufw allow 8080/tcp
sudo ufw delete allow 8080/tcp
```

部分系统使用 firewalld：

```bash
sudo firewall-cmd --state
sudo firewall-cmd --list-all
sudo firewall-cmd --add-port=8080/tcp --permanent
sudo firewall-cmd --reload
```

## 4. 连通性工具

```bash
ping -c 4 8.8.8.8
curl -I https://example.com
traceroute example.com
```

`ping` 失败不一定代表服务不可用，很多网络会禁 ICMP。HTTP 服务优先用 `curl` 验证。

## 面试案例

> 排查“服务访问不了”时，我会先在机器本地 curl 127.0.0.1，再看 `ss -lntp` 确认监听地址和端口，然后从外部 curl 公网 IP。如果本地通公网不通，重点检查安全组和防火墙。

