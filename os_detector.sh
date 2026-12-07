#!/usr/bin/env bash
# OS Detector by TTL
# Pings a host and guesses the operating system from the reply's TTL value.
#
# Usage: ./os_detector.sh <ip-or-hostname>

if [ -z "$1" ]; then
    echo "Usage: $0 <ip-or-hostname>"
    exit 1
fi

target="$1"

# Send a single ping (Linux/macOS syntax) and capture the output
output=$(ping -c 1 -W 2 "$target" 2>/dev/null)

if [ $? -ne 0 ]; then
    echo "[-] Host $target is unreachable or ICMP is blocked."
    exit 1
fi

# Extract the TTL value (works with "ttl=64" and "TTL=64")
ttl=$(echo "$output" | grep -oiE 'ttl=[0-9]+' | head -n1 | cut -d= -f2)

if [ -z "$ttl" ]; then
    echo "[-] Could not read the TTL from the ping reply."
    exit 1
fi

# Guess the OS from the default initial TTL (the reply TTL is lower after each hop)
if   [ "$ttl" -le 64 ];  then os="Linux / Unix / macOS (initial TTL 64)"
elif [ "$ttl" -le 128 ]; then os="Windows (initial TTL 128)"
else                          os="Solaris / AIX / Network device (initial TTL 255)"
fi

echo "[+] Target: $target"
echo "[+] TTL:    $ttl"
echo "[+] Likely OS: $os"
echo "[!] This is only a rough guess; TTL values can be changed."
