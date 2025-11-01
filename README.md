# 🛰️ Network Simulation using `tc` and Shell Scripting

This project simulates real-world network conditions — **latency**, **jitter**, **packet loss**, **bandwidth limits**, and **network partitions** — between two virtual machines using Linux’s `tc` (Traffic Control) and `iptables`.

## ⚙️ Requirements
- Two Linux VMs or servers
- `sudo` privileges
- Installed tools:
  ```bash
  sudo apt install -y iproute2 iptables netcat iperf3
  ```

## 🚀 Usage
### On Server (VM1)
```bash
sudo ./run_test.sh server
```

### On Client (VM2)
```bash
sudo ./run_test.sh client <server-ip>
```

### Apply delay, jitter, and loss
```bash
sudo ./netem_control.sh apply eth0 200 50 1 0
```

### Bandwidth limit
```bash
sudo ./netem_control.sh bandwidth eth0 1mbit 32 400
```

### Partition simulation
```bash
sudo ./partition_control.sh block <peer-ip>
sudo ./partition_control.sh unblock <peer-ip>
```

### Cleanup
```bash
sudo ./cleanup_all.sh eth0
```

### Automated demo
```bash
sudo ./demo_scenarios.sh eth0 <server-ip>
```
