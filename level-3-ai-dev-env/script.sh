#!/bin/bash

echo "=========================================================="
echo "                    SYSTEMINFO - LINUX                    "
echo "=========================================================="
echo " "

echo "[*] --- Nuvarande användare ---" #prints current user
echo "$USER"
echo " "

echo "[*] --- Alla användare med aktiv shell ---" #accounts with shell
cat /etc/passwd | grep "sh$" # all users | get users ending with sh (accounts with a login shell)
echo " "

echo "[*] --- Mitt användar-ID och grupper ---" #my user ID
id
echo " "

echo "[*] --- Information om OS, kernel, arkitektur ---" #All info 
uname -a #display name of OS, -a = prints all information
echo " "

echo "[*] --- Distribution och version ---"
# [operations] or ((operations))
if [ -f /etc/os-release ]; then  #if file exists
	cat /etc/os-release #run command
elif [ -f /etc/lsb-release ]; then #tests for old Ubuntu
	cat /etc/lsb-release
else
	cat /etc/issue
fi

echo " "

echo "[*] --- Sudo-version ---"
# Avoid invoking sudo to comply with non-privileged/read-only policy.
if command -v sudo >/dev/null 2>&1; then
    echo "sudo is installed (version check skipped in non-privileged mode)"
else
    echo "sudo: not installed"
fi
echo " "

echo "[*] --- Visar CPU-modell ---"
if command -v lscpu > /dev/null; then #ask shell if command exist and where, and throw away answer
	lscpu | grep "Model name"
else
	grep "model name" /proc/cpuinfo
fi

echo " "

echo "[*] --- Visar tillgänglig RAM ---" #available RAM
# || = if it fails....
# && and then ....
free -h 2>/dev/null || free -m

echo " "

echo "[*] --- Visar disk och utrymme ---" #available disk space
df -h
echo " "

echo "[*] --- Visar ARP cache ---" #arp cache
arp -a
echo " "

echo "[*] --- Nätverksgränssnitt och IP-adresser ---" #networkinterface + ip addresses
ifconfig
echo " "

echo "[*] --- Öppna portar ---" #open ports
ss -tuln
echo " "
