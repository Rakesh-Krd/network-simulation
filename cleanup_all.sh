#!/usr/bin/env bash
iface="${1:-}"
if [[ -z "$iface" ]]; then
  echo "Usage: sudo $0 <iface>"
  exit 1
fi
tc qdisc del dev "$iface" root 2>/dev/null || true
iptables -D OUTPUT -j DROP 2>/dev/null || true
iptables -D INPUT -j DROP 2>/dev/null || true
