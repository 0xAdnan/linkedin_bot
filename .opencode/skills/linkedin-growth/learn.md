# Learning loop, how the agent evolves

The agent does not change hard rules, caps, or approved claims. It only evolves
which outreach approaches it favors, based on real outcomes in
`state/activity-log.jsonl`.

## When to run the retro

- Every session: read `state/insights.md` and let it bias choices.
- Full retro: after about 10-15 connection/message attempts with outcomes, or
  weekly.

## Retro routine

1. Run `bash .opencode/skills/linkedin-growth/scripts/stats.sh --min 5`.
2. For each segment, identify the best and worst variants by positive rate,
   then conversion rate.
3. Sanity-check the log. Was a winner real, or one lucky conversation? Was a
   loser bad copy, weak fit, or poor timing?
4. Update `state/insights.md` with winners, retired variants, and hypotheses.
5. Put structural learnings in the session report.

## How insights bias behavior

- Prefer variants marked winning for that segment.
- Avoid variants marked retired.
- Keep a 10-20% exploration slot for new or unproven variants.

## Guardrails

- Never edit `voice.md`, `safety.md`, or hard rules based on stats.
- Do not invent claims or aggressive tactics to lift numbers.
- Small samples lie. Keep testing when unsure.
