# Turn a Folder of PDF Invoices into an Expense Spreadsheet

> Turn a local folder of PDF invoices into a spreadsheet-ready CSV with one row per unique invoice and totals by currency.

**Surface:** App, CLI · **Tested:** 2026-12-27, macOS

## 1. Result

A local Python script ran `pdftotext` on each sample PDF, wrote the CSV, and reopened it to check the exported rows. The table below is the script's Markdown output. The date column uses the invoice date, and each amount comes from the printed total including tax. The source filename lets you reopen the invoice behind any row.

| Date | Vendor | Invoice number | Currency | Total | Source PDF |
| --- | --- | --- | --- | ---: | --- |
| 2026-12-03 | Harborline Print Co. | HP-1268 | USD | 129.60 | `01-harborline-print.pdf` |
| 2026-12-09 | Willow Desk Supply | WD-774 | USD | 84.24 | `02-willow-desk.pdf` |
| 2026-12-12 | Linden Studio Rental | LS-402 | EUR | 214.20 | `03-linden-studio.pdf` |
| 2026-12-15 | Fern Courier Services | FC-0916 | EUR | 75.00 | `04-fern-courier.pdf` |

**Counts** · 5 PDFs read · 4 rows exported · 1 duplicate skipped · 0 flagged.

**Totals** · USD 213.84 · EUR 289.20.

Skipped `05-print-archive-copy.pdf` because its vendor and invoice number match `01-harborline-print.pdf`.

## 2. You need

- A local Antigravity workspace in the app or CLI with terminal access to the invoice folder.
- The [five synthetic PDFs](../../examples/receipts-folder-to-expense-spreadsheet/) to try the prompt before using your own invoices.
- A local PDF text extractor such as Poppler's `pdftotext`, which produced the sample result.
- A spreadsheet app that can open a CSV and sum the Total column by Currency.

## 3. Prompt

```text
Goal
Create a spreadsheet-ready expense CSV from the PDF invoices in a local folder.

Input
Read the PDFs directly in examples/receipts-folder-to-expense-spreadsheet/.
Process them in filename order.

Output
Create output/expenses.csv with these columns: Date, Vendor, Invoice number,
Currency, Total, Source PDF. Return a Markdown preview, totals by currency,
counts of PDFs read, rows exported, duplicates skipped, and files flagged.
List skipped duplicates with their retained filenames, and flagged files with reasons.

Rules
Use the invoice date in YYYY-MM-DD format and the printed total including tax.
Use ISO currency codes and decimal amounts with two fractional digits.
Keep currencies separate. Do not estimate missing values.
Deduplicate by vendor and invoice number after trimming and ignoring case.
Keep the first matching file. Flag conflicts in date, currency, or amount for
review and exclude both entries from totals. Flag unreadable or incomplete files.
Read the original PDFs without modifying them.

Check
Reopen the CSV and recalculate the totals from its rows. Confirm that each
PDF is accounted for as exported, skipped as a duplicate, or flagged.
```

## 4. Verify it

- Open the CSV and count four data rows, with two in USD and two in EUR. Check that all five input files are accounted for.
- Filter by Currency and sum the Total column. Check for USD 213.84 and EUR 289.20.
- Check that Harborline Print Co. invoice `HP-1268` appears once, that the archive filename is listed as the sole duplicate, and that the flagged count is zero.

## 5. Limits and safety

Scanned PDFs need OCR before their text can be extracted. Review flagged rows against the PDFs before filing, especially when a total is unclear or two copies disagree. This workflow reads the original PDFs without modifying them. To undo an export, delete the generated CSV. Keep real invoices in a workspace where you can control access to the PDFs and the export.

## 6. Make it yours

- Add an Expense category column using your bookkeeping categories.
- Group the sheet by invoice month and keep each month's totals separate by currency.
- Add a Cost center column when the invoice includes a purchase order reference you can look up.
