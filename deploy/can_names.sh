#!/bin/bash
# Make can0 = MCP2515 on spi0.0 and can1 = spi0.1, regardless of probe order.
for i in can0 can1; do ip link set $i down 2>/dev/null; done
want() { for n in /sys/class/net/can* /sys/class/net/tmpcan*; do
  [ -e "$n/device" ] && readlink -f "$n/device" | grep -q "spi0\.$1\$" && basename "$n"; done; }
a=$(want 0); b=$(want 1)
[ "$a" = can0 ] && [ "$b" = can1 ] && exit 0
[ -n "$a" ] && ip link set "$a" name tmpcan0
[ -n "$b" ] && ip link set "$b" name tmpcan1
ip link set tmpcan0 name can0 2>/dev/null
ip link set tmpcan1 name can1 2>/dev/null
