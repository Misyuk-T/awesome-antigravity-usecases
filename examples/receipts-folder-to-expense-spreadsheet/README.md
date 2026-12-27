# Synthetic invoice fixtures

This folder has five text-extractable PDFs for a fictional buyer. Four are unique invoices and one is an intentional duplicate.

| Currency | Unique invoices | Expected total |
| --- | ---: | ---: |
| USD | 2 | 213.84 |
| EUR | 2 | 289.20 |

Expected counts are 5 PDFs read, 4 rows exported, 1 duplicate skipped, and 0 flagged. `05-print-archive-copy.pdf` repeats Harborline Print Co. invoice `HP-1268` from `01-harborline-print.pdf`. Its filename and footer differ so the duplicate can be found by vendor and invoice number.
