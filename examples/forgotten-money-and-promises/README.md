# Sample files for Forgotten Money and Unkept Promises

Ready-to-run sample inputs for the [Forgotten Money and Unkept Promises](../../usecases/google-ecosystem/forgotten-money-and-promises.md) recipe.

## Copy-paste prompt

Grab the ready-to-paste prompt in [PROMPT.md](PROMPT.md).

## Included sample files

- `01-airline-voucher.txt`
- `02-promised-refund.txt`
- `03-sent-ill-send-contract.txt`
- `04-sent-book-recommendation.txt`
- `05-sent-followup-done.txt`
- `06-newsletter-noise.txt`

## Expected result

- Flags $140 expiring voucher (reminder only since sender is no-reply) + $85 unconfirmed refund ($225 total) and 1 unkept contract quote promise
- Skips the fulfilled book recommendation (04 + 05) and ignores the conditional $500 promo newsletter (06)
- Writes 2 draft replies + 1 self-reminder in ./output/followups.md with exact source filenames and 0 emails sent
