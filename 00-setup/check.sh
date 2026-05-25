#!/usr/bin/env bash
set -euo pipefail

section() {
  printf '\n==== %s ====\n' "$1"
}

section "system"
hostnamectl || true
printf 'kernel: '
uname -r
printf 'current user: '
whoami
id

section "uptime and load"
uptime

section "memory"
free -h

section "disk"
df -h

section "inode"
df -ih

section "block devices"
lsblk

section "listening ports"
if command -v ss >/dev/null 2>&1; then
  ss -lntup || true
else
  netstat -lntup || true
fi

section "failed systemd units"
systemctl --failed || true

