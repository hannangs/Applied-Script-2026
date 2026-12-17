import platform
import sys
import hashlib
import time
import os

# --- 1. OS check: this script is intended for Windows ---
system = platform.system()
if system == "Windows":
    print("[+] Windows detected. Script continues...")
elif system == "Linux":
    print("[!] Linux detected. This script is for Windows. Exiting.")
    sys.exit()
elif system == "Darwin":
    print("[!] macOS detected. This script is for Windows. Exiting.")
    sys.exit()
else:
    print(f"[!] Unknown OS ({system}). This script is for Windows. Exiting.")
    sys.exit()

# --- 2. EICAR signature + SHA-256 IOC ---
# Paste the exact EICAR test string from the exercise PDF (page 5) between the quotes.
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR" + "-STANDARD-ANTIVIRUS-TEST-FILE!" + r"$H+H*"

sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")

# --- 3. Write the EICAR signature to a file ---
filnamn = "AV-TEST-NOT-DANGEROUS.txt"
try:
    with open(filnamn, "w") as f:
        f.write(eicar_str)
    print(f"[+] EICAR file written: {filnamn}")
except Exception as e:
    print(f"[!] Could not write the file: {e}")

# --- 4. Wait for AV/EDR (poll up to 15s), then report ---
print("[...] Waiting for AV/EDR to respond (up to 15s) ...")
removed = False
for i in range(15):
    time.sleep(1)
    if not os.path.exists(filnamn):
        removed = True
        break

if removed:
    print(f"[!!!] File removed/quarantined after ~{i + 1}s - AV works!")
else:
    print("[---] File STILL here after 15s - AV did not react.")