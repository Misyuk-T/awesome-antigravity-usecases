# Copy-paste prompt (forgotten-money-and-promises)

Open the `examples/forgotten-money-and-promises` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Audit a folder of Inbox and Sent emails for expiring credits, stalled refunds, and unkept promises, then write short local follow-up drafts.
Input: Every .txt file in this folder. Ignore README.md and PROMPT.md. Do not modify any input file.
Sample: Treat 2026-12-27 as today's date for this sample. For your own emails, use today's real date.
Output: ./output/followups.md (local Markdown file only).

Rules:
- Flag vouchers or credits expiring within 30 days and refunds promised more than 7 days ago with no confirmation email in the folder.
- Flag Sent emails containing a promise ("I'll send", "tomorrow", "tonight") only if no later Sent email in the folder fulfills that promise.
- Ignore marketing newsletters and conditional promo discounts (for example "$500 credit on orders over $2,000").
- Cite the exact source filename and dollar amount (if any) for every flagged item.
- Write a short, polite draft reply for each actionable human recipient. If the sender is a no-reply address, write a brief self-reminder with the booking/voucher reference instead of a reply draft.
- Never send emails, never modify mailbox state, and never create live drafts inside Gmail automatically.

Check:
Print counts for money items (with exact dollar total), unkept promises, fulfilled promises skipped, promo emails ignored, draft replies written, and self-reminders written.
```
