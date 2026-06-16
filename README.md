# PITCH LinkedIn Growth Agent (OpenCode)

An autonomous OpenCode agent that runs the LinkedIn growth-to-sales funnel for
**PITCH** (https://trypitch.co), the AI video editor that turns a task
description into a studio-quality narrated demo MP4.

It discovers ICP prospects, observes their public context, sends personalized
connection requests and DMs, and publishes useful posts from the PITCH
professional brand page. It does not like/react to posts or comment anywhere.
It drives a real logged-in LinkedIn session through a browser MCP and stays
inside conservative safety limits.

## Layout

```text
.opencode/
  agent/linkedin-growth.md
  skills/linkedin-growth/
    SKILL.md
    prospecting.md
    engagement.md
    outreach.md
    dm-templates.md
    learn.md
    voice.md
    safety.md
    content.md
    scripts/budget.sh
    scripts/init-state.sh
    scripts/stats.sh
    scripts/runner.sh
    state.example/
      prospects.jsonl
      activity-log.jsonl
      prospects-email.md
      pending-posts.md
      pending-actions.md
      insights.md
    state/
      private local runtime files, ignored by git
opencode.jsonc
```

## Portable State Model

The agent instructions, templates, scripts, and `state.example/` are safe to
share. Local runtime state is not.

Ignored local/private paths:

- `.browser-profile/` browser cookies, sessions, history, and login data
- `.playwright-mcp/` browser MCP page/console captures
- `.opencode/skills/linkedin-growth/state/*` prospects, logs, email records,
  runner files, and learned insights
- root-level captured profile/post/search markdown files

For a new user or fresh checkout:

```bash
bash .opencode/skills/linkedin-growth/scripts/init-state.sh
```

To intentionally wipe local state and start over:

```bash
RESET=1 bash .opencode/skills/linkedin-growth/scripts/init-state.sh
```

## Setup

1. Install OpenCode and Node.
2. Initialize local private state:
   `bash .opencode/skills/linkedin-growth/scripts/init-state.sh`.
3. Run `opencode` from this folder.
4. Log into LinkedIn manually in the visible browser once. Cookies persist in
   `./.browser-profile`.
5. Use a dedicated or risk-tolerant LinkedIn account. Automation can trigger
   platform limits.
6. The always-on runner defaults to a 24-hour active window and spreads bounded
   sessions across the day. Override with `ACTIVE_START` / `ACTIVE_END` if you
   want a narrower local-time window.

## Run

```bash
cd /home/adnan/Documents/linkedin_bot
opencode run --agent linkedin-growth "run a linkedin session"
```

## Always-on runner

```bash
bash .opencode/skills/linkedin-growth/scripts/runner.sh &
tail -f .opencode/skills/linkedin-growth/state/runner.log
touch .opencode/skills/linkedin-growth/state/PAUSE
touch .opencode/skills/linkedin-growth/state/STOP
```

Dry-run without touching LinkedIn:

```bash
DRY=1 RUN_ONCE=1 bash .opencode/skills/linkedin-growth/scripts/runner.sh
```

## Safety

Read `.opencode/skills/linkedin-growth/safety.md` before running. Start at about
25% of the connection/message/profile-view caps for a cold account and ramp
slowly. Reactions, comments, and follows stay disabled unless you intentionally
change the strategy.
