#!/usr/bin/env bash
# budget.sh — today's remaining LinkedIn-action budget from state/activity-log.jsonl
#
# The agent runs this at the start of every session (and before any action type
# it's unsure about) to stay under the daily caps in safety.md.
#
# Usage:
#   bash .opencode/skills/linkedin-growth/scripts/init-state.sh        # first run
#   bash .opencode/skills/linkedin-growth/scripts/budget.sh            # today
#   bash .opencode/skills/linkedin-growth/scripts/budget.sh 2026-06-08 # a day
#   bash .opencode/skills/linkedin-growth/scripts/budget.sh --json     # json
#
# Only actions with "result":"ok" count toward caps. The message cap covers
# both "message" and "followup". Caps below mirror safety.md. For a new/cold
# account, override with env vars (e.g. CAP_CONNECT=2) for the first few weeks.
set -euo pipefail

# --- caps (mirror safety.md) -------------------------------------------------
CAP_PROFILE_VIEW="${CAP_PROFILE_VIEW:-35}"
CAP_REACT="${CAP_REACT:-0}"
CAP_COMMENT="${CAP_COMMENT:-0}"
CAP_FOLLOW="${CAP_FOLLOW:-0}"
CAP_CONNECT="${CAP_CONNECT:-20}"
CAP_MESSAGE="${CAP_MESSAGE:-20}" # message + followup combined
CAP_POST="${CAP_POST:-2}"
CAP_DISCOVER="${CAP_DISCOVER:-30}"

# --- locate the log relative to this script ----------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"            # scripts/ -> skill root (contains state/)
LOG="$ROOT/state/activity-log.jsonl"

mkdir -p "$ROOT/state"
if [ ! -f "$LOG" ] && [ -f "$ROOT/state.example/activity-log.jsonl" ]; then
  cp "$ROOT/state.example/activity-log.jsonl" "$LOG"
fi

DAY=""; JSON=0
for arg in "$@"; do
  case "$arg" in
    --json) JSON=1 ;;
    *) DAY="$arg" ;;
  esac
done
[ -z "$DAY" ] && DAY="$(date +%F)"

if [ ! -f "$LOG" ]; then
  echo "No log at $LOG — assuming a fresh day (full budget)." >&2
  LOG="/dev/null"
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "budget.sh needs python3." >&2; exit 1
fi

DAY="$DAY" JSON="$JSON" \
CAP_PROFILE_VIEW="$CAP_PROFILE_VIEW" CAP_REACT="$CAP_REACT" \
CAP_COMMENT="$CAP_COMMENT" CAP_FOLLOW="$CAP_FOLLOW" \
CAP_CONNECT="$CAP_CONNECT" CAP_MESSAGE="$CAP_MESSAGE" CAP_POST="$CAP_POST" \
CAP_DISCOVER="$CAP_DISCOVER" \
python3 - "$LOG" <<'PY'
import json, os, sys

log = sys.argv[1]
day = os.environ["DAY"]
as_json = os.environ["JSON"] == "1"
caps = {
    "profile_view": int(os.environ["CAP_PROFILE_VIEW"]),
    "react": int(os.environ["CAP_REACT"]),
    "comment": int(os.environ["CAP_COMMENT"]),
    "follow": int(os.environ["CAP_FOLLOW"]),
    "connect": int(os.environ["CAP_CONNECT"]),
    "message": int(os.environ["CAP_MESSAGE"]),
    "post": int(os.environ["CAP_POST"]),
    "discover": int(os.environ["CAP_DISCOVER"]),
}
used = {k: 0 for k in caps}

try:
    with open(log) as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                e = json.loads(line)
            except json.JSONDecodeError:
                continue
            if str(e.get("ts", "")).split("T")[0] != day:
                continue
            if e.get("result") != "ok":
                continue
            a = e.get("action")
            if a in ("message", "followup"):
                used["message"] += 1
            elif a in used:
                used[a] += 1
except FileNotFoundError:
    pass

remaining = {k: max(0, caps[k] - used[k]) for k in caps}

if as_json:
    print(json.dumps({"day": day, "used": used, "caps": caps,
                      "remaining": remaining}, indent=2))
    sys.exit(0)

label = {"profile_view": "Profile views", "react": "Reactions",
         "comment": "Comments", "follow": "Follows",
         "connect": "Connections", "message": "Messages",
         "post": "Posts", "discover": "Discoveries"}
print(f"LinkedIn action budget for {day}")
print(f"{'action':<20} {'used':>5} {'cap':>5} {'left':>5}")
print("-" * 38)
for k in ("profile_view", "react", "comment", "follow", "connect", "message", "post", "discover"):
    flag = "  <-- CAP HIT" if remaining[k] == 0 else ""
    print(f"{label[k]:<20} {used[k]:>5} {caps[k]:>5} {remaining[k]:>5}{flag}")
PY
