#!/bin/bash

echo "=========================================================="
echo "                    SYSTEMINFO - LINUX                    "
echo "=========================================================="
echo " "

echo "[*] --- Användare med aktiv shell ---"
cat /etc/passwd | grep "sh$"
