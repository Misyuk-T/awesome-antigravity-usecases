# Forgotten Money and Unkept Promises

Scan a folder of Inbox and Sent emails for two quiet leaks: money sitting on the table (expiring airline vouchers, refunds promised more than 7 days ago with no confirmation) and commitments you made in Sent mail ('I will send this tomorrow') that never got a follow-up. It filters out promo newsletters and already-fulfilled promises, then writes short, polite draft replies in a local Markdown file.

## Why it is worth running

Most people lose hundreds of dollars a year to forgotten vouchers and leave small promises dangling in Sent mail. Keeping the output strictly in a local draft file gives you full control before anything ever touches your live mailbox.

## Copy-paste prompt

Open the `examples/forgotten-money-and-promises` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/forgotten-money-and-promises/PROMPT.md](../../examples/forgotten-money-and-promises/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/forgotten-money-and-promises/](../../examples/forgotten-money-and-promises/)

- Flags $140 expiring voucher (reminder only since sender is no-reply) + $85 unconfirmed refund ($225 total) and 1 unkept contract quote promise
- Skips the fulfilled book recommendation (04 + 05) and ignores the conditional $500 promo newsletter (06)
- Writes 2 draft replies + 1 self-reminder in ./output/followups.md with exact source filenames and 0 emails sent

## Use it on your own data

Export a month of Inbox and Sent emails (or connect a read-only Gmail tool), remove the Sample date line so the agent uses today's date, and keep the strict drafts-only rule so nothing is ever sent automatically.
