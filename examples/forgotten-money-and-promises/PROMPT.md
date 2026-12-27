# Copy-paste prompt (forgotten-money-and-promises)

Open this folder in Google Antigravity and paste the prompt below:

```text
Goal: Audit an email folder for forgotten money (expiring credits, unreceived refunds) and unkept promises in Sent mail, then write short follow-up drafts.
Input: ./examples/forgotten-money-and-promises/*.txt (skip README.md; treat 2026-12-27 as today)
Output: ./output/followups.md

Rules:
- Flag expiring vouchers/credits and refunds promised more than 7 days ago with no confirmation email.
- Flag Sent emails containing unfulfilled commitments ("I'll send", "tomorrow", "tonight") ONLY if no later Sent email in the folder actually fulfilled the promise.
- Ignore marketing newsletters and conditional promo discounts (e.g. "$500 credit on orders over $2,000").
- Write short, polite draft replies in ./output/followups.md. NEVER send emails automatically.

Check:
Print counts for money items (with exact dollar total), unkept promises, fulfilled promises skipped, and promo emails ignored.
```
