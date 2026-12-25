---
description: Global workflow rules: git worktree requirement for repositories (except knowledge-wiki) and Karpathy LLM Wiki defaults.
---

# Git Worktree Workflow

- Never edit files directly on the `main` branch in any repository (except `~/projects/knowledge-wiki` — see Karpathy LLM Wiki below).
- Before making any repository edits, create a new git worktree and branch from `main` (following the repository's existing worktree convention if one exists; otherwise `.claude/worktrees/<name>` with branch `worktree-<name>`):
  - `git worktree add -b worktree-<name> .claude/worktrees/<name> main`
- Apply all file edits inside the new worktree directory and keep the `main` working tree clean.
- When running validations inside a worktree that shares tooling with the main checkout (e.g., `.venv/`), invoke the main checkout's binaries against the worktree files.
- Do not commit, merge, or push unless explicitly requested.

# Karpathy LLM Wiki

- Default wiki repository: `~/projects/knowledge-wiki` (`/home/wacavitg/projects/knowledge-wiki`), using `raw/` and `wiki/` under that root per the `karpathy-llm-wiki` skill.
- Always work directly on the `main` branch in `~/projects/knowledge-wiki` — never create git worktrees (e.g., under `.claude/worktrees/`) for wiki operations.
- When the user says `"save it"`, save/archive the session to `~/projects/knowledge-wiki` following the `karpathy-llm-wiki` skill rules without asking for the path.

@[Personal Claude Code Instructions](~/.claude/CLAUDE.md)
