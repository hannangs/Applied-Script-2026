# Exercise 0: Information gathering in Linux environments

A Bash script that automates the first phase of a security assessment. It collects basic information about users, the system, hardware
and network, and points out details that may indicate weaknesses.

![Screenshot of the script running](dump.png)

## What the script collects

| Category | Command | Why it matters |
|---|---|---|
| Users | `echo "$USER"` | Who is running the script |
| Users | `cat /etc/passwd \| grep "sh$"` | Accounts that can log in. Service accounts should not have a shell |
| Users | `id` | Groups such as `sudo`, `adm` or `docker` can lead to privilege escalation |
| System | `uname -a` | Kernel version. Old kernels have known vulnerabilities |
| System | `/etc/os-release` | Distribution and version |
| System | `sudo -V` | sudo version. Old versions have known privilege escalation bugs |
| Hardware | `lscpu` | CPU model |
| Hardware | `free -h` | RAM, total and used |
| Hardware | `df -h` | Disks and free space |
| Network | `arp -a` | Other machines on the local network |
| Network | `ifconfig` | IP addresses and network interfaces |
| Network | `ss -tuln` | Open ports: which services are listening |

## How to run

```bash
chmod +x script.sh
./script.sh                    # output in the terminal
./script.sh > out.txt 2>&1     # save everything, including errors, to a file
```

Run as a normal user. No root privileges are needed.

## Compatibility with older systems

The script was tested on **Kali Linux 2026.3** and **Metasploitable 2** (Ubuntu 8.04, kernel 2.6.24).
Three commands did not exist on the older system, so the script falls back to alternatives:

| New command | Missing on old systems because | Fallback |
|---|---|---|
| `/etc/os-release` | The file was introduced around 2012 | `/etc/lsb-release`, then `/etc/issue` |
| `lscpu` | The command did not exist | `/proc/cpuinfo` |
| `free -h` | The `-h` flag is not supported | `free -m` |

The script does not stop if a single command fails.
