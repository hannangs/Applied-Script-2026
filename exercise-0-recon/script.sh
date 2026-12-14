#!/bin/bash

echo "=========================================================="
echo "                    SYSTEMINFO - LINUX                    "
echo "=========================================================="
echo " "

echo "[*] --- Nuvarande användare ---"
echo "$USER"
echo " "

echo "[*] --- Alla användare med aktiv shell ---"
cat /etc/passwd | grep "sh$"
echo " "

echo "[*] --- Mitt användar-ID och grupper ---"
id
echo " "

echo "[*] --- Information om OS, kernel, arkitektur ---"
uname -a
echo " "

echo "[*] --- Distribution och version ---"
cat /etc/os-release
echo " "

echo "[*] --- Sudo-version ---"
sudo -V 2>/dev/null | grep "Sudo ver"
echo " "

echo "[*] --- Visar CPU-modell ---"
lscpu | grep "Model name"
echo " "

echo "[*] --- Visar tillgänglig RAM ---"
free -h
echo " "

echo "[*] --- Visar disk och utrymme ---"
df -h
echo " "

echo "[*] --- Visar ARP cache ---"
arp -a
echo " "

echo "[*] --- Nätverksgränssnitt och IP-adresser ---"
ifconfig
echo " "

echo "[*] --- Öppna portar ---"
ss -tuln
echo " "

