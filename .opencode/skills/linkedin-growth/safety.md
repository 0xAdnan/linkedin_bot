# Safety, rate limits & LinkedIn account hygiene

**Read this first, every session.** LinkedIn aggressively limits automation,
scraping, repetitive connection requests, and unsolicited messaging. Treat the
account as fragile and valuable. The goal is durable, credible social selling,
not maximum actions per hour.

## Daily caps (hard limits, never exceed)

These are conservative starting points for a warm, established account. For a
new/cold account, use about 25% of these for the first 2-3 weeks and ramp
slowly.

| Action | Per day | Notes |
|---|---:|---|
| Profile views | 35 | Only profiles you are genuinely evaluating |
| Reactions | 0 | Disabled. Do not like/react anywhere |
| Comments | 0 | Disabled. Do not comment anywhere |
| Follows | 0 | Disabled. Build through connections and DMs |
| Connection requests | 20 | Personalized, no mass connecting |
| Messages/follow-ups | 20 | Existing connections only unless LinkedIn permits |
| Posts | 2 | Brand page only, at least 4h apart |
| New prospects discovered | 30 | Scoring + dedupe, not blind adds |

Before each action, check today's remaining budget by running
`bash .opencode/skills/linkedin-growth/scripts/budget.sh`. If a cap is hit, skip
that action type for the rest of the day. For a new/cold account, run with
overrides, e.g. `CAP_CONNECT=2 CAP_MESSAGE=2 bash ...budget.sh`. Do not
override reactions, comments, or follows above `0` unless the user explicitly
changes this strategy.

## Human-like pacing

- Randomize delays between actions: roughly 60s-6min, never a fixed interval.
- Work in short sessions. LinkedIn is especially sensitive to bursts.
- Vary the pattern: read feeds, visit a profile, inspect company context, pause.
- Read before acting. Never like/react/comment anywhere.
- The runner may be configured for a 24-hour active window, but still use
  bounded sessions, randomized gaps, daily caps, and no rapid repeated actions.

## Account hygiene

- Use a real, complete LinkedIn profile with a clear role, photo, headline, and
  relevant experience. Empty or anonymous profiles doing outbound are risky.
- Do not send a connection request unless the person is qualified and the note
  can reference something specific.
- Use the user profile for prospecting, connection requests, and DMs. Use the
  PITCH professional brand page for posts only.
- To publish posts, use the left-side "My pages" section or navigate directly
  to `https://www.linkedin.com/company/117165141/admin/dashboard/`.
- Do not withdraw/re-send requests, mass follow/unfollow, or open many profiles
  in rapid succession.
- If LinkedIn shows a checkpoint, CAPTCHA, "commercial use limit", temporary
  restriction, unusual activity warning, or verification prompt, STOP
  immediately, log it, and report.

## Spam avoidance

- Never send identical or near-identical notes/messages.
- Never like/react to posts and never comment anywhere.
- Never message someone who has not accepted your connection unless LinkedIn
  explicitly allows it and the action is clearly appropriate.
- Never scrape emails from LinkedIn profiles or hidden/contact-info panels.
- Only store emails that are voluntarily shared by the prospect, or clearly
  published as business contact emails on official company/contact pages.
- Email follow-up must be human-reviewed, relevant, low volume, and include an
  easy opt-out. Do not add people to bulk newsletters or sequences from this bot.
- Max 1 connection request. If it stays pending, wait. Do not cancel/retry.
- Max 2 message touches to a silent connected prospect, ever.

## Kill-switch conditions

- Any LinkedIn warning, checkpoint, verification prompt, CAPTCHA, or limit.
- A daily cap reached early.
- Multiple negative replies, reports, or blocks.
- Login/session looks broken or an action cannot be confirmed.
- Browser automation starts opening profiles or sending requests faster than the
  pacing rules allow.

Log the reason to `state/activity-log.jsonl` as a `failed` or `skipped` entry
and include it in the session report.

## Self-healing & resilience

LinkedIn changes UI often. Adapt carefully, do not guess.

- Re-observe before acting. If a click/type fails, take a screenshot + read the
  DOM and locate the control by visible text/role.
- Retry once, then stop. If it still fails, log `failed` and move on.
- Circuit breaker: 3 consecutive failed actions, or any action you cannot
  confirm, stops the session.
- Never fake success. If you cannot verify a connection request, message, or
  brand-page post landed, it did not.
