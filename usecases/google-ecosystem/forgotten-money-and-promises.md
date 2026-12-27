# Find the money and promises you forgot in Gmail

> Scan your inbox and Sent folder for expiring flight credits, unreceived refunds, and "I'll send it tomorrow" promises you never kept — and draft the follow-ups without auto-sending a single email.

**Surface:** App, CLI · **Fixture verified:** 2026-12-27, macOS *(sample emails and totals verified locally)*

## 1. Result

Running the prompt on the six synthetic Alex Reyes emails (`examples/forgotten-money-and-promises/`, treating `2026-12-27` as today and skipping `README.md`) isolates the real money and unkept promises while ignoring promos and already-completed threads:

```text
Files scanned:     6 (01 through 06, skipping README.md)
Money to recover:  2 items ($225.00 total)
  • $140.00 — Airline flight credit expiring in 12 days (01-airline-voucher.txt)
  •  $85.00 — Refund promised "within 5 business days" 23 days ago, no confirmation (02-promised-refund.txt)
Unkept promises:   1
  • Jordan — "I'll send the updated quote tomorrow" with no follow-up (03-sent-ill-send-contract.txt)
Ignored cleanly:
  • Sam PDF promise (fulfilled same evening in 05-sent-followup-done.txt)
  • "$500 credit" newsletter promo (requires $2,000 spend, 06-newsletter-noise.txt)
Drafts written:    output/followups.md (3 short draft replies; 0 emails sent)
```

## 2. You need

- Sample inbox: [`examples/forgotten-money-and-promises/`](../../examples/forgotten-money-and-promises/)
- No accounts needed for the sample

<details>
<summary>Connecting your real Gmail (read-only)</summary>

1. Connect the Gmail plugin/MCP in Antigravity with read-only scopes (or export a recent `mbox` slice via Google Takeout).
2. Restrict the search window to the last 90–180 days on your first run so you don't drown in old threads.
3. Never grant unattended send permissions — always review drafts yourself before sending.

</details>

## 3. Prompt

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

## 4. Verify it

1. Confirm total recoverable money is exactly `$225.00` (`$140` voucher + `$85` refund), and the `$500` newsletter promo is NOT included.
2. Confirm Jordan's quote appears under unkept promises while Sam's PDF does NOT (fulfilled in `05-sent-followup-done.txt`).
3. Confirm each item in `output/followups.md` cites the exact source filename.

## 5. Limits and safety

- **What to watch for:** Marketing emails phrased as "Your $500 credit is waiting!" can get misclassified as refundable money unless conditional spend promos are explicitly rejected.
- An email thread alone cannot prove a card refund never hit your bank account — always check your card statement before sending a refund follow-up.
- Undo is trivial: delete `./output/followups.md`.

## 6. Make it yours

- Add a search for annual subscriptions renewing in the next 30 days ("your trial ends", "upcoming charge").
- Group unkept promises by urgency so work clients appear above casual friend threads.
- Run once a quarter on the last 90 days of Gmail to catch forgotten deposits and warranty claims.
