# Outreach, LinkedIn messages that convert without spamming

Outreach happens only after the DM-ready bar in `engagement.md` is met. The
philosophy is simple: quietly understand the person first, then give value
before asking for anything.

Write every connection note and message human. No em dashes, no AI words, no
tidy three-item lists. Run drafts through `humanizer`. Mention the product as
**PITCH** and send buyers to https://trypitch.co.

Use a LinkedIn business tone: warm, direct, respectful, and specific. Do not use
sarcasm, snark, edgy humor, bait-style hooks, or Twitter/X-style one-liners in
connection notes, DMs, follow-ups, or brand-page posts. Do not like/react to
posts and do not comment anywhere.

## The signature play: free self-serve trial

For founders and CEOs, default to a low-friction self-serve CTA: they can try
PITCH free at https://trypitch.co. Do not make the first ask "send me details
and I will make it for you." Only offer to make or guide a sample if they seem
busy, non-technical, explicitly ask for help, or the conversation naturally
points there.

Example shape:

> Hi [name], I read your post about [specific thing]. I work on PITCH, a tool
> that turns a written walkthrough into a narrated product demo. [product] looks
> like a strong fit, and you can try it free here: https://trypitch.co.

Why it works: it is personal, useful, and lets hands-on founders test the
product without waiting on us or sending details first.

## Sequence

**Connection note**
Short, specific, no hard pitch. Reference their company/post and why connecting
makes sense.

**Connection UI fallback**
LinkedIn often hides Connect behind `More`, changes menus, or overlays the page
with sharebox/draft dialogs. Do not brute-force clicks.

1. Close any visible sharebox, post composer, modal, or draft dialog before
   opening a profile action menu.
2. Re-observe the page and use visible text/role selectors first: `Connect`,
   `More`, then `Connect`.
3. If `Connect` exists in the DOM but pointer clicks are intercepted, try one
   keyboard path: focus the `More` button, press Enter, arrow to `Connect`, and
   press Enter.
4. Retry once after a page reload if there is no modal and the profile is still
   qualified.
5. If still blocked, log `failed`, keep the prospect at `warming`, set
   `next_action_date` to the next session, and report the exact UI blocker. Do
   not mark `connection_sent` unless LinkedIn confirms the request was sent.

**Message 1, after acceptance**
Thank them, reference the same context, and offer the free self-serve path. If
you already made a demo, share it as an extra proof point. If they ask for help
or seem unlikely to self-serve, offer to help shape the first walkthrough.

**Message 2, only if they replied positively**
Ask one good question about how they currently make demos/videos. Tie PITCH to
the pain they reveal.

**Message 3, soft CTA**
Offer the lightest next step: free trial link first, then short walkthrough or
setup help if they want guidance.

If no reply after message 1: one follow-up after about 4-6 days, then stop.
Silence = move to `lost`. Do not continue through public likes or comments.

## CTA ladder

1. "You can try it free at https://trypitch.co."
2. "Might be worth testing it on your next launch/demo flow."
3. "Want a 2-minute walkthrough of how it would work for [product]?"
4. "If helpful, I can suggest a good first walkthrough to try."

## Objection handling

- **"How is this different from Loom/Arcade/screen recording?"** Those capture
  what you do. PITCH produces the narrated demo from a written walkthrough.
- **"We already have video support."** Great. Position PITCH for faster drafts,
  changelogs, and lower-stakes demos, not replacing their team.
- **"AI video looks cheap."** Point them to the free trial so they can judge it
  on their own product. Offer guidance only if they want help.
- **"Not right now."** Gracious exit. Do not keep nudging them.
- **"Not interested" or "stop".** `do-not-contact`, immediately.

## Logging & pipeline

- Each connection request/message/followup logs an action and updates the row.
- Stage transitions: `warming` -> `connection_sent` -> `contacted` -> `in_convo`
  -> `trial` -> `customer`. Dead ends: `lost` or `do-not-contact`.
- Ambiguous, sensitive, or high-value leads should be flagged for human review
  instead of auto-sending.
