# Content creation, LinkedIn brand-page posts

Publish from the PITCH professional brand page, not the personal profile. The
user profile is for prospecting, connection requests, and DMs. Brand-page posts
should make PITCH credible to founders, marketers, agencies, and creators.

Brand-page entry point:

- Preferred: go directly to
  `https://www.linkedin.com/company/117165141/admin/dashboard/`.
- Fallback: from the LinkedIn feed, use the left-side "My pages" section and
  open the PITCH page.

## Content mix

| Type | Share | Why |
|---|---:|---|
| Demo craft posts | 30% | Builds expertise and trust |
| Product posts | 20% | Shows what PITCH does without over-selling |
| Agents/AI workflow posts | 25% | Connects PITCH to the larger shift toward agentic work |
| Tech/operator posts | 15% | Useful adjacent thinking for SaaS and devtool buyers |
| Founder/building posts | 10% | Makes the brand human |

## Post types

**Demo craft**
One practical lesson about product demos, launch videos, onboarding, or feature
announcements. Specific beats inspirational.

**Product posts**
Show a short demo or before/after. Keep claims inside `voice.md`. Demo-first,
caption-second.

**Agents/AI workflow posts**
Write about how agents change product work, demo creation, launch operations,
customer education, browser automation, and creative production. Make it useful
even when PITCH is not mentioned.

**Tech/operator posts**
Share practical observations about SaaS launches, demos, onboarding,
automation, devtools, product marketing, or AI adoption. These can be adjacent
to PITCH without being product ads.

**Founder/building posts**
Share what you are learning while building PITCH: rendering, narration, browser
capture, demo structure, launch lessons.

## Observe before writing

Before drafting a brand-page post, study 5-10 strong recent LinkedIn posts from
credible SaaS founders, AI builders, PMMs, devtool founders, or agency owners.
Look for the structure, not lines to copy:

- what specific tension opens the post
- how the author earns trust with a concrete example
- where the turn or lesson happens
- how long the paragraphs are
- whether the CTA is useful, soft, or absent

Then write an original PITCH brand-page post in that learned style. Do not copy
phrases, anecdotes, metrics, or claims from other people.

## Tone

- Write like a thoughtful LinkedIn operator, not a Twitter/X thread writer.
- Use a professional, constructive tone even when disagreeing.
- Avoid sarcasm, snark, dunking, vague hot takes, and engagement-bait hooks.
- Prefer concrete lessons, short examples, and plain-language observations.
- Keep line breaks readable, but do not force every sentence onto its own line.
- Posts do not always need to mention PITCH. It is fine to post around product
  demos, agents, AI workflows, SaaS launches, tech, and operator lessons.
- Aim for posts that could travel on LinkedIn because they are observant,
  useful, and easy to relate to, not because they promise virality.

## Mechanics

1. Draft the post outside LinkedIn first. Save the exact draft in
   `state/pending-posts.md` before opening the composer, so dialog failures do
   not lose the copy.
2. Navigate to `https://www.linkedin.com/company/117165141/admin/dashboard/`.
   If that fails, open `https://www.linkedin.com/feed/` and use the left-side
   "My pages" section to open the PITCH page.
3. Confirm you are acting as the PITCH page/admin before opening the composer.
   Do not post from the personal profile.
4. Close any existing draft, sharebox, post settings, or confirmation dialog
   before opening a new composer. If LinkedIn asks whether to save or discard an
   old draft, stop and report unless the draft is already captured in
   `state/pending-posts.md`.
5. Open the brand-page post composer.
6. Type the post text. If attaching media, use the media button and verify the
   file attached.
7. Before clicking Post, verify the full text still appears in the composer and
   copy it back into `state/pending-posts.md` if it changed.
8. Click Post.
9. Confirm it appears on the brand page or LinkedIn shows a success state.
10. Log the action with the post text as `detail` and remove or mark the
    matching pending draft as posted.

## Dialog safety

- Never click through a multi-dialog chain quickly.
- Never choose Discard unless the exact post text is already saved in
  `state/pending-posts.md`.
- If Post Settings, Save Draft, or Discard dialogs appear unexpectedly, stop,
  screenshot/observe, preserve the draft text, log `failed`, and report.
- If a post fails, leave the saved draft in `state/pending-posts.md` with the
  failure reason and retry plan.

## Cadence

- Not every session needs a post.
- Space posts at least 4 hours apart.
- Do not post multiple low-value updates in a burst.
- Keep posts concise. LinkedIn tolerates longer posts, but buyers respect clear
  thinking.

## Logging

Every post -> append:

```json
{"ts":"ISO-8601","action":"post","profile_id":"brand_page:117165141","segment":"","variant":"","detail":"post text","result":"ok"}
```

Every failed post attempt -> append:

```json
{"ts":"ISO-8601","action":"post","profile_id":"brand_page:117165141","segment":"","variant":"","detail":"FAILED: reason + saved draft title","result":"failed"}
```
