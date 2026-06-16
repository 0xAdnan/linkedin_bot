#!/usr/bin/env bash
# runner.sh — LinkedIn "always-on" orchestrator.
#
# The PROCESS runs continuously; LinkedIn activity happens in short, bounded
# `opencode run` sessions on a randomized cadence. It backs off once daily caps
# are hit. A 24/7 stream of continuous LinkedIn actions is exactly what gets
# accounts restricted; this runner spreads limited sessions across the day.
#
# First:   bash .opencode/skills/linkedin-growth/scripts/init-state.sh
# Start:   bash .opencode/skills/linkedin-growth/scripts/runner.sh &
# Watch:   tail -f .opencode/skills/linkedin-growth/state/runner.log
# Stop:    touch .opencode/skills/linkedin-growth/state/STOP
# Pause:   touch .opencode/skills/linkedin-growth/state/PAUSE
#
# Test the scheduling without touching X:
#   DRY=1 RUN_ONCE=1 bash .opencode/skills/linkedin-growth/scripts/runner.sh
#
# Tunables (env vars):
#   ACTIVE_START=0 ACTIVE_END=24  active window (local 24h clock)
#   MIN_GAP=1500  MAX_GAP=5400    seconds between sessions (default 25–90 min)
#   SESSION_CMD="opencode run --agent linkedin-growth 'run a linkedin session'"
#   MAX_FAILS=3                   consecutive session failures before the loop stops
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../../../.." && pwd)"
cd "$ROOT"

ACTIVE_START="${ACTIVE_START:-0}"
ACTIVE_END="${ACTIVE_END:-24}"
MIN_GAP="${MIN_GAP:-1500}"
MAX_GAP="${MAX_GAP:-5400}"
MAX_FAILS="${MAX_FAILS:-3}"
SESSION_CMD="${SESSION_CMD:-opencode run --agent linkedin-growth \"run a linkedin session\"}"
DRY="${DRY:-0}"
RUN_ONCE="${RUN_ONCE:-0}"

STATE_DIR="$ROOT/.opencode/skills/linkedin-growth/state"
LOG="$STATE_DIR/runner.log"
PID="$STATE_DIR/runner.pid"
STOP="$STATE_DIR/STOP"
PAUSE="$STATE_DIR/PAUSE"
BUDGET="$SCRIPT_DIR/budget.sh"

bash "$SCRIPT_DIR/init-state.sh" >/dev/null

log() { echo "$(date '+%F %T') | $*" | tee -a "$LOG" >&2; }

cleanup() { rm -f "$PID"; log "runner stopped."; }
trap cleanup EXIT
trap 'log "signal received, exiting."; exit 0' INT TERM

echo $$ > "$PID"
log "runner started (pid $$) | active hours ${ACTIVE_START}-${ACTIVE_END} | gap ${MIN_GAP}-${MAX_GAP}s | dry=$DRY"

rand_between() { # lo hi -> random int in [lo,hi]
  local lo=$1 hi=$2
  echo $(( lo + (RANDOM * (hi - lo + 1) / 32768) ))
}

in_active_hours() {
  local h; h=$(date +%-H)
  [ "$h" -ge "$ACTIVE_START" ] && [ "$h" -lt "$ACTIVE_END" ]
}

caps_exhausted() { # true if no budget left for any outbound action type
  command -v python3 >/dev/null 2>&1 || return 1
  bash "$BUDGET" --json 2>/dev/null | python3 -c '
import json,sys
try: d=json.load(sys.stdin)
except Exception: sys.exit(1)
r=d.get("remaining",{})
# exhausted only when every outbound action type is at 0
sys.exit(0 if all(r.get(k,1)==0 for k in ("profile_view","connect","message","discover")) else 1)
'
}

fails=0
while true; do
  [ -f "$STOP" ] && { log "STOP file present — exiting. Remove linkedin-growth state/STOP to allow restart."; rm -f "$STOP"; exit 0; }

  if [ -f "$PAUSE" ]; then
    log "PAUSED (linkedin-growth state/PAUSE present). Sleeping 10m."
    sleep 600; continue
  fi

  if ! in_active_hours; then
    nap=$(rand_between 1200 2400)
    log "outside active hours ($(date +%H:%M)). Sleeping ${nap}s."
    sleep "$nap"; continue
  fi

  if caps_exhausted; then
    nap=$(rand_between 3000 5400)
    log "daily caps exhausted. Backing off ${nap}s (resumes tomorrow / after window)."
    sleep "$nap"; continue
  fi

  log "starting bounded session: $SESSION_CMD"
  if [ "$DRY" = "1" ]; then
    log "[dry-run] would run the session now."
    rc=0
  else
    if eval "$SESSION_CMD" >>"$LOG" 2>&1; then rc=0; else rc=$?; fi
  fi

  if [ "$rc" -eq 0 ]; then
    fails=0
    log "session finished ok."
  else
    fails=$((fails+1))
    log "session FAILED (rc=$rc). consecutive failures: $fails/$MAX_FAILS."
    if [ "$fails" -ge "$MAX_FAILS" ]; then
      log "circuit breaker: $MAX_FAILS failures in a row — stopping. A human should check (login? UI change? rate-limited?)."
      exit 1
    fi
  fi

  [ "$RUN_ONCE" = "1" ] && { log "RUN_ONCE set — exiting after one iteration."; exit 0; }

  gap=$(rand_between "$MIN_GAP" "$MAX_GAP")
  log "sleeping ${gap}s until next session (~$((gap/60)) min)."
  sleep "$gap"
done
