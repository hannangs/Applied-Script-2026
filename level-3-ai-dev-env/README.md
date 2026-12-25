# Level 3 – AI-assisted development environment (OpenCode)

This exercise is about setting up an AI-assisted development environment with
OpenCode and steering the agent with clear rules and least-privilege permissions.
The full working project, with its issues, pull requests and branch protection,
lives in its own repo:

**Live repo:** https://github.com/hannangs/ai-mini-linux

## What was done
- Installed OpenCode and created a fine-grained PAT with least-privilege permissions.
- Protected `main` with a ruleset (requires a PR, blocks force-push).
- `opencode.json` – permission rules for the agent: ask before editing, allow safe
  reads, deny `git push`, `gh pr merge`, `sudo`, `rm -rf` and `curl | sh`.
- `AGENTS.md` – project map, code standard, guardrails, AI attribution
  (`Assisted-by: OpenCode`), and the rule that AGENTS.md wins over a skill's instructions.
- `VISION.md` – the project's goals and direction.
- `script.sh` – a recon script reviewed by the agent in Plan mode before building.
- Skills: `commit-message` (my own) and `bash-linux` (imported, read-only, `risk: critical`).
- Subagent: `security-reviewer` (write-protected via `edit: deny`).

## Workflow
All work went through feature branches and pull requests with review before merge
(see PR #4, #5, #7 and #8 in the live repo). The agent could not push or merge on
its own – a human reviewed and approved every change.

## Files in this folder
Copies of the key artifacts (`AGENTS.md`, `VISION.md`, `opencode.json`, `script.sh`,
`.opencode/`). The full history with issues and PRs is in the live repo above.
