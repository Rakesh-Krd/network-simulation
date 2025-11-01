#!/usr/bin/env bash
set -euo pipefail
cmd="${1:-}"
peer="${2:-}"

if [[ -z "$cmd" || -z "$peer" ]]; then
  echo "Usage: sudo $0 {block|unblock} <peer_ip>"
  exit 1
fi

if [[ $EUID -ne 0 ]]; then
  echo "Run with sudo"
  exit 2
fi

case "$cmd" in
  block)
    iptables -I OUTPUT -d "$peer" -j DROP
    iptables -I INPUT -s "$peer" -j DROP
    ;;
  unblock)
    iptables -D OUTPUT -d "$peer" -j DROP 2>/dev/null || true
    iptables -D INPUT -s "$peer" -j DROP 2>/dev/null || true
    ;;
esac
