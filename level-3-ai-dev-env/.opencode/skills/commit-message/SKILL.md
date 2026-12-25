---
name: commit-message
description: Writes a Conventional Commits message in English from the staged diff. Use when the user asks for a commit message.
---

## Workflow
1. Run `git diff --staged` and read the changes.
2. Propose one message: `<type>: <short description in English>`, with type from Conventional Commits (feat, fix, docs, test, refactor, chore).
3. Keep the subject line under 72 characters; add a body only if the reason isn't obvious.
4. If the change was made with AI assistance, add the line `Assisted-by: OpenCode (<model>)` in the body, per AGENTS.md.
5. Show the message and wait for my approval before committing.
