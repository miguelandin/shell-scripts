#!/bin/sh

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: This script must be run as root (use sudo)." >&2
    exit 1
fi

if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <interface1> [interface2 ... interfaceN]" >&2
    exit 1
fi

for iface in "$@"; do
    # Strip any @ifX suffix if copied directly from 'ip link'
    iface=$(printf '%s' "$iface" | cut -d'@' -f1)

    # 1. Check if the interface exists in the kernel
    if [ ! -e "/sys/class/net/$iface" ]; then
        echo "[ERROR] $iface: Does not exist." >&2
        continue
    fi

    # 2. Safeguard against loopback or physical hardware
    if [ "$iface" = "lo" ] || [ -e "/sys/class/net/$iface/device" ]; then
        echo "[SKIPPED] $iface: Physical hardware or loopback (cannot be deleted)." >&2
        continue
    fi

    # 3. Check operstate and delete the virtual interface
    state=$(cat "/sys/class/net/$iface/operstate" 2>/dev/null)
    echo "[DELETING] $iface (current state: ${state:-unknown})..."

    if ip link delete "$iface" 2>/dev/null; then
        echo "  -> $iface successfully deleted."
    else
        echo "  -> Failed to delete $iface (it may be in use or locked)." >&2
    fi
done
