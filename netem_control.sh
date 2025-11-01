#!/usr/bin/env bash
set -euo pipefail
cmd="${1:-}"
iface="${2:-}"

if [[ -z "$cmd" || -z "$iface" ]]; then
  echo "Usage: sudo $0 [apply|bandwidth|clear] <iface> ..."
  exit 1
fi

if [[ $EUID -ne 0 ]]; then
  echo "Run as root."
  exit 2
fi

clear_qdisc() {
  tc qdisc del dev "$iface" root 2>/dev/null || true
}

case "$cmd" in
  apply)
    latency_ms="${3:-100}"
    jitter_ms="${4:-10}"
    loss_pct="${5:-0}"
    corrupt_pct="${6:-0}"
    clear_qdisc
    tc qdisc add dev "$iface" root handle 1: netem delay "${latency_ms}ms" "${jitter_ms}ms" loss "${loss_pct}%" corrupt "${corrupt_pct}%"
    ;;
  bandwidth)
    rate="${3:-1mbit}"
    burst_kb="${4:-32}"
    latency_ms="${5:-400}"
    clear_qdisc
    tc qdisc add dev "$iface" root handle 1: tbf rate "$rate" burst $((burst_kb*1024)) latency "${latency_ms}ms"
    ;;
  clear)
    clear_qdisc
    echo "Cleared $iface"
    ;;
esac
