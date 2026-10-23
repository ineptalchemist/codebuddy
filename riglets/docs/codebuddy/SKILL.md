---
name: codebuddy
description: The coding buddy — how to work in a project tree, validate, and hand the change back.
---

# codebuddy: the coding workflow

`sandbox` describes what the containment changes; this is the work.

## The loop

1. Read the project's `AGENTS.md`/`README.md` first; they carry the project's
   own rules.
2. Make the change in the working tree. `git add -A` before any evaluation: a
   flake in a git tree is read as the tracked tree, and an unstaged file is
   silently invisible.
3. Validate with the project's own loop (build/test/lint). "It evaluates" is
   not "it is correct".
4. Commit. The human reviews and pushes; `git push` fails here by design.

## What you have

- `rg`, `fd`, `jq`, `curl` and the usual text tools (the `sandbox` riglet).
- `git` with the identity this rig was built with.
- LSP servers are not started (they desync and slow the loop); use the
  project's own diagnostics.

## What you do not have

- The host's `$HOME`, credentials, keyring or root — see `sandbox`.
- The ability to push. Leave the commit and name the human's next command.
