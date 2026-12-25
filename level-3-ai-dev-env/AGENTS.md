# AGENTS.md

Project guidance for `ai-mini-linux` (a small Linux system-info Bash script).

## Coding Rules

- **Shell target:** Bash only. Use shebang `#!/usr/bin/env bash`.
- **Strictness:** Use `set -euo pipefail`. Every optional command/probe must have a fallback (for example `command -v tool >/dev/null 2>&1 || ...`) so missing tools degrade gracefully instead of causing an exit.
- **Structure/style:** Keep a single script file (`script.sh`). Use functions. Keep the sectioned terminal output structure.
- **Naming/formatting:**
  - Lowercase `snake_case` for variables and function names.
  - 4-space indentation.
  - English comments only.
  - Comments explain **why**, not **what**.
- **Lint/format:** `shellcheck` must pass and `bash -n` must be clean. `shfmt` is optional.

## Security Checks

- **Code safety rules:**
  - No `sudo`.
  - No destructive commands (for example `rm -rf`, disk/partition changes, service changes).
  - No `curl|sh` or remote code execution patterns.
  - No outbound network calls.
  - No hardcoded secrets, credentials, tokens, or personal data.
  - Never write outside the repository folder.
  - Handle missing commands and missing/empty input gracefully.
- **Runtime/privilege rules:**
  - Script must run as a normal user.
  - Script must **not** require root.
  - Do not escalate privileges; degrade gracefully when information is unavailable.
- **Review/checks before merge:**
  - `shellcheck script.sh` (must pass)
  - `bash -n script.sh` (must be clean)

## Project Constraints

- **Target platform:** Linux, primarily Debian/Kali family; fall back gracefully on other distros.
- **Output:** Readable terminal output in English.
- **Dependencies/tools:** Prefer common/built-in tools. Any new dependency must be justified and must have a fallback.
- **Behavior:** Read-only and local only. The script collects system information for display; it must not modify the system or exfiltrate data.

## AI Usage

- Commits and PRs made with AI assistance must include the line `Assisted-by: OpenCode (<model>)` in the commit message.
- AI-generated pull requests must carry the `ai-assisted` label and must state which AI model was used.

## Skills

- If a skill's instructions contradict these rules, AGENTS.md always wins.
