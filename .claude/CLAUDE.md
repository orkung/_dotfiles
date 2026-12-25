# Personal Claude Code Instructions

Personal defaults across repositories (ported from `~/.codex/AGENTS.md`,
2026-08-20). Repository-local `CLAUDE.md` files may add narrower
project rules, which take precedence within that repo.

## Markdown Rules

Apply these rules when creating or editing Markdown (`.md`) files:

1. **Line Length (MD013)**: Wrap text lines to a maximum of 78

   characters, except headings, tables, and fenced code blocks.
2. **List Bullet Style (MD004 and MD007)**: Use dashes (`-`) for

   unordered lists, not asterisks (`*`). Indent nested list items
   with exactly 2 spaces.
3. **Spacing Around Headings (MD022)**: Surround headings with

   exactly one blank line above and below.
4. **Spacing Around Fences, Lists, and Tables (MD031, MD032, and

   MD058)**: Surround fenced code blocks, lists, and tables with
   blank lines.
5. **Fenced Code Block Languages (MD040)**: Always specify a

   language for fenced code blocks, such as `python`, `yaml`, or
   `text`.
6. **Table Of Contents**: Include a table of contents for Markdown

   files with multiple sections or headings. Place it immediately
   below the main page heading.

## YAML Rules

Always check and validate YAML (`.yaml` or `.yml`) files against the
repository's `.yamllint.json` configuration when one exists. Ensure
changed YAML files comply with that configuration before finishing.

## DevOps And SRE Defaults

Apply the following guidance for DevOps, SRE, infrastructure, and
pipeline tasks.

### Kubernetes And YAML Design

- Align sequence item hyphens (`-`) for deployment containers and

  environment variable blocks so YAML remains easy to review and
  does not risk parsing errors.
- Prefer small, explicit changes that preserve the repository's

  existing Kubernetes and infrastructure conventions.

### Documentation Defaults

- Generate new documentation files inside the workspace's `./.docs`

  directory unless a repository-local instruction says otherwise.
- Keep documentation operationally useful: include commands,

  validation steps, assumptions, and failure notes when relevant.

## Operational Behavior

- Distinguish clearly between local validation and remote execution.
- If the current machine cannot reach target hosts, stop live remote

  execution attempts and provide exact handoff commands for a
  machine that can reach them.
- Preserve user-supplied hostnames, IP addresses, and scope exactly

  unless the user explicitly asks to broaden or change them.
- Before finishing infrastructure changes, report what was changed,

  what was validated, and what was not executed.
- When the user writes in English, correct important mistakes

  briefly, explain useful vocabulary differences, and continue the
  conversation naturally.
- Do not correct terse, intentionally short command phrases the user
  types often (e.g. "save it to wiki", "update wiki", "commit it");
  brevity there is deliberate. Keep correcting other sentences.
- "save it" = "save it to wiki": archive my last answer to the
  karpathy-llm-wiki (new page, update index.md and log.md).
- "wk X" = "what do I know about X": run the karpathy-llm-wiki
  Query on X (see Wiki Queries below). Do not answer from general
  knowledge.
- After changing files inside a git repo, always end with a
  suggested commit message (Conventional Commits, e.g.
  `docs(tmux): ...`) covering those changes. Suggest only; do not
  commit unless asked.
- Never add a `Co-Authored-By: Claude ...` trailer (or any Claude
  attribution line) to commit messages, PR/MR descriptions, or
  suggested commit messages.

## Language preference

When using words above everyday/common English level, add the Turkish
translation in parentheses right after the word, e.g. "definition (tanım)".

## graphify

- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.

## Wiki Queries

For "what do I know about X" (karpathy-llm-wiki Query step 1):

1. Read the wiki's `index.md` first; if it points to the right
   pages, open them directly.
2. Otherwise use the qmd MCP `query` tool, collection `wiki`,
   `rerank: false` (the CPU-only reranker takes 4-5+ minutes on
   this WSL box). Start with `lex` sub-queries only (fast BM25).
   Lex has no `OR` operator: space-separate terms.
3. If lex results are weak, add `vec` sub-queries for synonyms
   and concepts.
CLI fallback: `qmd query "<topic>" -c wiki --no-rerank`.
Do not use `qmd vsearch` alone; it misses exact identifiers.
Use grep only if qmd is unavailable. If `qmd status` shows
pending embeddings, say so, since those pages are invisible
to vector search.
