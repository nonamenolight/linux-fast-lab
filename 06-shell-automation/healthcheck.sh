#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME="${SERVICE_NAME:-linux-fast-lab-demo}"
PORT="${PORT:-8080}"
DISK_THRESHOLD="${DISK_THRESHOLD:-80}"
MEM_THRESHOLD="${MEM_THRESHOLD:-80}"

section() {
  printf '\n==== %s ====\n' "$1"
}

warn() {
  printf 'WARN: %s\n' "$1"
}

section "time"
date

section "load"
uptime

section "memory"
free -h
mem_used_percent="$(free | awk '/Mem:/ { printf "%.0f", $3 / $2 * 100 }')"
if [ "$mem_used_percent" -ge "$MEM_THRESHOLD" ]; then
  warn "memory usage is ${mem_used_percent}%"
else
  printf 'memory usage is %s%%\n' "$mem_used_percent"
fi

section "disk"
df -h
df -P | awk 'NR > 1 { gsub("%", "", $5); if ($5 >= threshold) printf "WARN: %s usage is %s%% mounted on %s\n", $1, $5, $6 }' threshold="$DISK_THRESHOLD"

section "service"
if command -v systemctl >/dev/null 2>&1; then
  if systemctl is-active --quiet "$SERVICE_NAME"; then
    printf '%s is active\n' "$SERVICE_NAME"
  else
    warn "$SERVICE_NAME is not active"
    systemctl status "$SERVICE_NAME" --no-pager || true
  fi
else
  warn "systemctl not found"
fi

section "port"
if command -v ss >/dev/null 2>&1; then
  ss -lntp | grep ":${PORT} " || warn "port ${PORT} is not listening"
else
  netstat -lntp | grep ":${PORT} " || warn "port ${PORT} is not listening"
fi

section "http health"
if command -v curl >/dev/null 2>&1; then
  curl -fsS "http://127.0.0.1:${PORT}/health" || warn "http healthcheck failed"
  printf '\n'
else
  warn "curl not found"
fi

