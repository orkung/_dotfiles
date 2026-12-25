#!/usr/bin/env bash
# Auto "save it": 10 min after Claude replies with no new prompt, archive the
# answer to the wiki, commit + push, refresh the qmd index.
#   UserPromptSubmit -> wiki-autosave.sh prompt   (records last prompt)
#   Stop             -> wiki-autosave.sh stop     (schedules a worker)
#   worker           -> wiki-autosave.sh run <sid> <cwd> <ts>
set -u
WIKI_REPO="$HOME/projects/personal/knowledge-wiki"
DELAY="${WIKI_AUTOSAVE_DELAY:-600}"
STATE="$HOME/.cache/wiki-autosave"
LOG="$STATE/autosave.log"
mkdir -p "$STATE"

# The archiving run's own Stop/Prompt hooks must not schedule another save.
[ -n "${WIKI_AUTOSAVE:-}" ] && exit 0

# Decide from the last user prompt whether the answer is worth archiving.
# Return 0 = archive, 1 = skip.
should_archive() {
  local p
  p=$(tr '[:upper:]' '[:lower:]' <<<"$1" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
  [ "${#p}" -lt 5 ] && return 1  # typos like "kjj"
  case "$p" in
    "" | "save it"* | "update wiki"* | "wk "* \
      | "what do i know about"* | "commit it"* | "go on" | "continue" \
      | "thanks"* | "thank you"* | "ok" | "okay" | "hi" | "hello") return 1 ;;
    "[cross-session"* | "<cross-session"*) return 1 ;;  # agent notices, not you
  esac
  return 0
}

case "${1:-}" in
  prompt)
    in=$(cat)
    sid=$(jq -r '.session_id // empty' <<<"$in")
    [ -n "$sid" ] && jq -r '.prompt // ""' <<<"$in" >"$STATE/$sid.prompt"
    exit 0 ;;

  stop)
    in=$(cat)
    sid=$(jq -r '.session_id // empty' <<<"$in")
    cwd=$(jq -r '.cwd // empty' <<<"$in")
    [ -n "$sid" ] && [ -n "$cwd" ] || exit 0
    should_archive "$(cat "$STATE/$sid.prompt" 2>/dev/null)" || exit 0
    ts=$(date +%s%N)
    echo "$ts" >"$STATE/$sid.stop"
    setsid nohup "$0" run "$sid" "$cwd" "$ts" >>"$LOG" 2>&1 </dev/null &
    exit 0 ;;

  end)
    # Session killed/closed: flush a pending save now instead of after DELAY.
    # A new ts makes the still-sleeping delayed worker exit as stale.
    in=$(cat)
    sid=$(jq -r '.session_id // empty' <<<"$in")
    cwd=$(jq -r '.cwd // empty' <<<"$in")
    [ -n "$sid" ] && [ -n "$cwd" ] && [ -f "$STATE/$sid.stop" ] || exit 0
    ts=$(date +%s%N)
    echo "$ts" >"$STATE/$sid.stop"
    echo "$(date -Is) $sid: session ended, saving now" >>"$LOG"
    WIKI_AUTOSAVE_DELAY=0 setsid nohup "$0" run "$sid" "$cwd" "$ts" \
      >>"$LOG" 2>&1 </dev/null &
    exit 0 ;;

  run)
    sid=$2 cwd=$3 ts=$4
    sleep "$DELAY"
    # A newer reply rescheduled, or a new prompt arrived after this reply.
    [ "$(cat "$STATE/$sid.stop" 2>/dev/null)" = "$ts" ] || exit 0
    [ -f "$STATE/$sid.prompt" ] && \
      [ "$(stat -c %Y "$STATE/$sid.prompt")" -gt "$((ts / 1000000000))" ] && exit 0
    rm -f "$STATE/$sid.stop"

    # One save at a time across all sessions: index.md/log.md are shared.
    exec 9>"$STATE/lock"
    flock -w 3600 9 || { echo "$(date -Is) $sid: lock timeout"; exit 1; }
    echo "$(date -Is) $sid: saving (cwd $cwd)"

    if [ -n "${WIKI_AUTOSAVE_DRY:-}" ]; then echo "DRY: would save + commit"; exit 0; fi

    # --fork-session: archive from a copy, never append to your session.
    (cd "$cwd" && WIKI_AUTOSAVE=1 claude -p --resume "$sid" --fork-session \
      --permission-mode acceptEdits --add-dir "$WIKI_REPO" -- "save it") \
      || { echo "$(date -Is) $sid: claude save failed"; exit 1; }

    cd "$WIKI_REPO" || exit 1
    git add -A wiki
    if git diff --cached --quiet; then
      echo "$(date -Is) $sid: nothing to commit"
    else
      mapfile -t titles < <(git diff --cached -U0 wiki/log.md \
        | sed -n 's/^+## \[[0-9-]*\] [a-z]* | \(Archived: \)\{0,1\}//p')
      if [ "${#titles[@]}" -eq 1 ]; then
        subj="docs(wiki): archive ${titles[0]}"
      else
        subj="docs(wiki): archive ${#titles[@]} pages"
      fi
      body=$(printf -- '- %s\n' "${titles[@]}")
      git commit -q -m "${subj:0:100}" -m "$body" \
        && GIT_TERMINAL_PROMPT=0 git push -q \
        && echo "$(date -Is) $sid: pushed: $subj" \
        || echo "$(date -Is) $sid: commit/push failed"
      deleted=$(git diff --name-only --diff-filter=DR HEAD~1 HEAD -- wiki)
    fi

    orphans() { qmd status 2>/dev/null | sed -n 's/.*Orphaned: *\([0-9]*\).*/\1/p'; }
    qmd update >/dev/null
    qmd status 2>/dev/null | grep -q 'need embedding' && qmd embed >/dev/null
    before=$(orphans)
    if [ -n "${deleted:-}" ] || [ -n "$before" ]; then
      qmd cleanup >/dev/null || echo "$(date -Is) $sid: qmd cleanup failed"
      echo "$(date -Is) $sid: qmd cleanup: orphans ${before:-0} -> $(orphans || true)"
    fi
    echo "$(date -Is) $sid: qmd refreshed" ;;
esac
