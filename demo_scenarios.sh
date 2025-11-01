#!/usr/bin/env bash
iface="${1:-}"
server_ip="${2:-}"
if [[ -z "$iface" || -z "$server_ip" ]]; then
  echo "Usage: sudo $0 <iface> <server_ip>"
  exit 1
fi

echo "Running demo scenarios..." | tee results.txt

echo "Baseline test:" | tee -a results.txt
./run_test.sh client "$server_ip" | tee -a results.txt

echo "Applying latency and jitter..." | tee -a results.txt
./netem_control.sh apply "$iface" 200 50 1 0
./run_test.sh client "$server_ip" | tee -a results.txt

echo "Applying bandwidth limit..." | tee -a results.txt
./netem_control.sh bandwidth "$iface" 1mbit 32 400
./run_test.sh client "$server_ip" | tee -a results.txt

echo "Clearing settings..." | tee -a results.txt
./netem_control.sh clear "$iface"
