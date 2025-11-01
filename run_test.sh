#!/usr/bin/env bash
set -euo pipefail
role="${1:-}"

if [[ $role == "server" ]]; then
  echo "Starting server on port 9000..."
  nc -lk 9000 > /dev/null
elif [[ $role == "client" ]]; then
  server_ip="${2:-}"
  if [[ -z "$server_ip" ]]; then
    echo "Usage: $0 client <server_ip>"
    exit 1
  fi
  echo "Sending 50MB to $server_ip:9000..."
  time dd if=/dev/zero bs=1M count=50 2>/dev/null | nc "$server_ip" 9000
  ping -c 5 "$server_ip"
else
  echo "Usage: $0 {server|client <server_ip>}"
  exit 1
fi
