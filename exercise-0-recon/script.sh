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
# sudo = run commands as root
# -V = version only
# > sends output to a file
# 2> send error to ..... 
# 2>&1 send to same space as normal output
# 2>/dev/null send error message to trash can 
# | sends result to next command
sudo -V 2>/dev/null | grep "Sudo ver"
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
