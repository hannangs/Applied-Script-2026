# Exercise 1: Upload script to GitHub

Version control of the recon script from Exercise 0 with Git, and publishing it on GitHub.
The script itself is in [exercise-0-recon](../exercise-0-recon/).

## Workflow

```bash
git clone https://github.com/hannangs/Applied-Script-2026.git
git add <file>
git commit -m "Describe the change"
git push
```

## Security choices

- **Fine-grained Personal Access Token** with access to this repository only and the
  minimum permission needed (*Contents: Read and write*), with an expiry date at the end of the course.
- **`.gitignore`** excludes `*.txt`, so output files with system information never reach GitHub.
- **The screenshot** only shows the first part of the output, without network details.

## Problems I solved

| Problem | Cause | Solution |
|---|---|---|
| "Invalid username or token" | The token was never pasted. The VM did not share the clipboard | Checked the length with `echo ${#TOKEN}`, copied the token inside the VM |
| "Permission denied" (403) | The token lacked write permission | New token with *Contents: Read and write* |
| File still "modified" after push | `git add` and `git commit` were skipped | The order is add → commit → push |
| "Divergent branches" | Changes made both on GitHub and locally | `git pull --no-rebase`, then push |
