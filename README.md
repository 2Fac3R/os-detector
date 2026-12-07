# OS Detector by TTL

A simple Bash script that guesses the operating system of a remote host by reading the TTL (Time To Live) value from a ping reply.

## How it works

Different operating systems use different default initial TTL values for ICMP packets. Each router hop along the way decreases the TTL by one, so the TTL you see in the reply is at or below the original default. The script sends one ping, reads the TTL, and maps it to the closest default.

| TTL in reply | Likely OS                          |
|--------------|------------------------------------|
| 64 or less   | Linux / Unix / macOS               |
| 65 to 128    | Windows                            |
| 129 to 255   | Solaris / AIX / network devices    |

## Requirements

- Bash
- `ping` (Linux/macOS syntax: `-c 1 -W 2`)

The script is not compatible with Windows CMD or PowerShell as-is. Use WSL or Git Bash with a Linux-style `ping`.

## Usage

```bash
chmod +x os_detector.sh
./os_detector.sh <ip-or-hostname>
```

### Example

```bash
./os_detector.sh 192.168.1.10
```

Sample output:

```
[+] Target: 192.168.1.10
[+] TTL:    128
[+] Likely OS: Windows (initial TTL 128)
[!] This is only a rough guess; TTL values can be changed.
```

## Limitations

- This is only a heuristic. TTL defaults can be changed by the administrator, and some devices use unusual values.
- The target must answer ICMP echo requests. Firewalls that block ping will make the host appear unreachable.
- Many hops between you and the target can lower the TTL enough to cause a wrong guess (for example, a Windows host 70 hops away would look like a 64-based system).
- Some network devices and Linux/Windows hosts behind NAT or proxies may report misleading values.

## Legal notice

Only scan hosts you own or have permission to test.
