# 05-disk-filesystem: 磁盘、inode、目录排查

本节目标：能定位“磁盘满了”和“还有空间但写不了文件”的问题。

## 1. 查看磁盘

```bash
df -h
df -ih
lsblk
mount | column -t
```

`df -h` 看容量，`df -ih` 看 inode。小文件过多时，容量可能没满但 inode 已耗尽。

## 2. 找大目录和大文件

```bash
sudo du -xh --max-depth=1 / | sort -h
sudo du -xh --max-depth=1 /var | sort -h
sudo find /var -type f -size +100M -exec ls -lh {} \; 2>/dev/null
```

## 3. 已删除但仍占用的文件

进程打开了大文件，文件被删除后空间不释放：

```bash
sudo lsof | grep deleted
```

处理方式通常是重启对应进程，而不是盲目重启服务器。

## 4. 实验：制造并清理磁盘文件

在 `/tmp` 创建 100M 文件：

```bash
dd if=/dev/zero of=/tmp/linux-fast-lab-bigfile bs=1M count=100
ls -lh /tmp/linux-fast-lab-bigfile
df -h /tmp
rm -f /tmp/linux-fast-lab-bigfile
```

## 面试案例

> 磁盘告警时，我会先用 `df -h` 判断哪个挂载点满了，再用 `du -xh --max-depth=1` 从根目录逐层定位大目录。若删除文件后空间没释放，会用 `lsof | grep deleted` 查找仍持有文件句柄的进程。

