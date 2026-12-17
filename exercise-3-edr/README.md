# Exercise 3: AV/EDR malware test (Windows)

A Python script creates the harmless **EICAR** test file and checks whether the
system's antivirus/EDR detects, quarantines, or removes it. A PowerShell script
reads the detection telemetry.

## Files
| File | Description |
|---|---|
| `av-test.py` | Checks the OS, computes the EICAR SHA-256 (IOC) + VirusTotal link, writes the EICAR file, polls for the AV/EDR response |
| `get-telemetry.ps1` | Queries the Windows Defender log for Event ID 1116 (detection) and 1117 (action) |
| `dump.png` | Both scripts running + the VirusTotal SHA-256 |
| `norton-detection.png` | Norton Security History showing the EICAR detection |

## How to run
```powershell
python av-test.py
powershell -ExecutionPolicy Bypass -File .\get-telemetry.ps1
```
Requires Windows with an active AV. `av-test.py` exits safely on non-Windows systems.

## Result
- **Threat name logged:** `EICAR Test-NOT virus!!!`
- **Action logged:** Quarantined
- **By:** Norton 360 (the active AV on this machine)
- **EICAR SHA-256:** `275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f`

## Finding: Norton 360 vs Windows Defender
This machine runs **Norton 360** as its primary AV, so Windows automatically **disabled Defender's real-time protection**. As a result:
- `get-telemetry.ps1` finds **no** Event 1116/1117 — the Defender log is inactive while Norton is primary.
- Norton's **real-time Auto-Protect did not auto-quarantine** the EICAR file on write (the 15s poll found it still present).
- Norton's **on-demand scan immediately detected and quarantined** it and logged it in **Security History** (see `norton-detection.png`).

This is documented Norton/Symantec behaviour: as the active AV, its real-time check can report "no threat" for a script-written text file, while a manual scan detects and removes it. The scripts are correct; the behaviour reflects the real AV in use.

## Security note
The EICAR string is a harmless, industry-standard AV test signature, not real malware. In av-test.py it is assembled from parts at runtime so the full signature never sits in the source file (which would otherwise get the script itself quarantined).
