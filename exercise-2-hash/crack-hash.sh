#!/bin/bash
#
# MD5 Hash Cracker med Hashcat (mask-attack)
# Användning: ./crack-hash.sh [HASH_FILE] [MASK]

HASH_FILE="${1:-my_passwords.txt}"      # fil med MD5-hashar
MASK="${2:-?d?d?d?d?d?d?d?d?d?d?d}"      # 11 siffror (?d = 0-9)
HASH_TYPE="0"                            # 0 = MD5
ATTACK_MODE="3"                          # 3 = mask-attack

# Kontrollera att hashcat finns
if ! command -v hashcat &> /dev/null; then
    echo "[FEL] hashcat är inte installerat!"
    exit 1
fi

echo "=== MD5 Hash Cracker (mask-attack) ==="
hashcat --version | head -n 1
echo "Fil: $HASH_FILE | Mask: $MASK"
echo ""

# Kör mask-attacken
hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3 --force

echo ""
echo "[!] Knäckta lösenord:"
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show --force
