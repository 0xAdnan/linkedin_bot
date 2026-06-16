# Prospect Emails

Store only permission-safe business emails for later human-reviewed follow-up.

Do not scrape emails from LinkedIn profiles, LinkedIn contact-info panels,
posts, comments, or hidden/private surfaces. Do not guess, enrich, buy, or infer
emails. Do not add anyone to bulk newsletters or automated sequences from this
file.

Allowed sources:

- The prospect voluntarily shares their business email in a DM.
- An official company website or contact page clearly publishes a business
  contact email.
- A public company page lists a role-based contact such as `hello@`, `sales@`,
  `founders@`, or `contact@`.

For each email, add one row:

| Date | Name | Company | LinkedIn URL | Email | Source URL/context | Consent/source basis | Suggested follow-up | Status |
|---|---|---|---|---|---|---|---|---|

Status values: `new`, `emailed`, `replied`, `do-not-contact`, `bounced`.

If someone opts out or says no, mark `do-not-contact` and do not email them.
