#!/usr/bin/env bash

# 1. Check if any process/agent is running
PROCESSES=(
    "pacman" "yay" "paru" "apt" "dnf"
    "cargo" "node" "python" "claude" "aider"
    "wget" "curl" "aria2c" "git"
)

for proc in "${PROCESSES[@]}"; do
    if pgrep -x "$proc" > /dev/null || pgrep -f "$proc" > /dev/null; then
        exit 1 # Block sleep
    fi
done

# 2. Check if Audio is actively playing via PipeWire/PulseAudio
# Looks for sinks currently in the 'RUNNING' state
if pactl list sinks 2>/dev/null | grep -q "State: RUNNING"; then
    exit 1 # Block sleep
fi

# 3. (Optional) Check for active heavy network traffic (e.g. downloads)
# If RX speed on your primary interface is over ~500 KB/s (500000 bytes/sec)
IFACE=$(ip route | awk '/default/ {print $5}' | head -n1)
if [ -n "$IFACE" ]; then
    RX1=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes)
    sleep 1
    RX2=$(cat /sys/class/net/"$IFACE"/statistics/rx_bytes)
    DIFF=$((RX2 - RX1))

    # 500 KB/s threshold (adjust as needed)
    if [ "$DIFF" -gt 500000 ]; then
        exit 1 # Block sleep
    fi
fi

# Safe to sleep
exit 0
