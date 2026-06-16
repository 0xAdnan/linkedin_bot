# Prospecting, who to target & how to find them

Goal: find people on LinkedIn who plausibly need product demo, onboarding,
launch, or marketing videos and could buy PITCH. Quality over volume.

## ICP segments

| Segment | Who | Core pain PITCH solves | Buying trigger |
|---|---|---|---|
| `founder` | SaaS founders, indie hackers, small-team startup CEOs | Need polished demos without hiring video help | Launching, fundraising, shipping a feature |
| `growth` | Growth, PMM, product marketing, demand gen at SaaS/devtools | Need repeatable demo, changelog, launch clips | Campaign launches, new feature announcements |
| `agency` | B2B marketing agencies, demo/video producers, consultants | Demo production eats margin and turnaround | Client load, revisions, scaling delivery |
| `creator` | Devrel, educators, course creators, technical creators | Tutorials and walkthroughs need polish | Publishing courses, webinars, tutorials |

## Where / how to search

Use LinkedIn search, company pages, post search, and people who appear in
relevant conversations. Rotate queries; do not hammer one search page. Public
posts are for observation and qualification only. Do not like/react or comment.

**Founders / shippers**
- `SaaS founder launched`
- `founder product demo`
- `building in public SaaS`
- posts containing "we just launched", "Product Hunt", "new feature"

**Growth / SaaS marketing**
- people titles: `Product Marketing Manager`, `Growth Lead`, `Head of Marketing`
- posts containing "demo video", "product launch", "changelog", "webinar"
- companies hiring for product marketing, video, content, or demand generation

**Agencies / freelancers**
- `B2B SaaS marketing agency`
- `product demo video agency`
- posts about client video, revisions, turnaround, onboarding content

**Creators / educators**
- `developer advocate tutorial`
- `course creator SaaS`
- posts about walkthroughs, tutorials, editing time, webinars

## Strong signals (raise score)

- Has a real product/company link (+3)
- Recently launched or shipped something demoable in the last 30 days (+3)
- Explicitly mentions demo/video/content production pain (+4)
- Active on LinkedIn in the last 14 days (+2)
- Buyer or influencer: founder, PMM, growth lead, devrel, agency owner (+2)
- Public content suggests they value high-quality demos (+1)

## Disqualify or skip

- No product/company, unclear role, dormant account
- Obvious competitor or employee at a direct video-demo competitor
- Huge brand with a likely in-house video team and no personal buying path
- Profile looks fake, spammy, or engagement-farmed
- Anti-AI / anti-automation stance in recent posts
- Already in pipeline or already a customer

## Lead scoring

Sum the signals above. Set `score` on the prospect row.

- `>= 8` high priority. Observe and connect/message first.
- `4-7` standard. Normal observation and outreach cadence.
- `< 4` park or skip. Do not spend connection requests.

## Recording a prospect

Before adding, dedupe by `profile_id` or normalized LinkedIn `url`. New qualified
prospects are appended at stage `new` with `score`, `segment`, `relationship`,
`product_url`, and a one-line `why` used later for personalization.

## Email capture

Do not scrape emails from LinkedIn profiles, contact-info panels, posts, or
comments. If a prospect voluntarily shares a business email in DM, or the
company's official site/contact page clearly publishes a business email, record
it in `state/prospects-email.md` with the source and consent basis. Prefer
role-based or company emails over personal addresses. Do not use guessed,
enriched, leaked, or third-party-scraped emails.
