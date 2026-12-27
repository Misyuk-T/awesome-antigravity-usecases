# Awesome Antigravity Use Cases

[![Check Links and Recipe Structure](https://github.com/Misyuk-T/awesome-antigravity-usecases/actions/workflows/check-links.yml/badge.svg)](https://github.com/Misyuk-T/awesome-antigravity-usecases/actions/workflows/check-links.yml)

Reproducible, copy-paste workflows for **Google Antigravity** (App, IDE, and CLI) that solve real problems a plain chat window cannot handle — local files, terminal scripts, browser automation, scheduled jobs, and multimodal artifacts.

> **Unofficial community collection.** Every recipe includes a synthetic sample in [`examples/`](examples/) so you can run it safely in 2 minutes without uploading private data.

---

## Start Here

| I want to… | Surface | Category | Recipe |
|---|---|---|---|
| Turn a folder of PDF invoices into a reconciled Excel workbook | App, CLI | Files & Docs | [PDF Invoices → Excel](usecases/files-and-docs/receipts-folder-to-expense-spreadsheet.md) |
| Turn a CSV file into an offline interactive HTML dashboard | App, CLI | Content & Visuals | [CSV → HTML Dashboard](usecases/content-and-visuals/csv-to-interactive-html-dashboard.md) |
| Auto-clean my Downloads folder every week (with full undo) | App (`/automation`) | Scheduled | [Weekly Downloads Cleanup](usecases/scheduled-automations/weekly-downloads-folder-cleanup.md) |
| Turn a screen recording into a Markdown guide with screenshots | App, CLI | Content & Visuals | [Video → Step-by-Step Guide](usecases/content-and-visuals/screen-recording-to-step-by-step-guide.md) |

---

## Categories

### Files & Docs
- [Turn a Folder of PDF Invoices into an Expense Spreadsheet](usecases/files-and-docs/receipts-folder-to-expense-spreadsheet.md) — extract vendors, dates, currencies, and flag duplicate invoices into a clean workbook.

### Scheduled Automations
- [Clean Up Your Downloads Folder Every Week, with Undo](usecases/scheduled-automations/weekly-downloads-folder-cleanup.md) — move old installers and exact duplicates to a review folder with a generated rollback script.

### Content & Visuals
- [Turn a CSV File into an Interactive HTML Dashboard](usecases/content-and-visuals/csv-to-interactive-html-dashboard.md) — build a standalone offline HTML dashboard with live filters, charts, and script-verified totals.
- [Turn a Screen Recording into a Step-by-Step Guide with Screenshots](usecases/content-and-visuals/screen-recording-to-step-by-step-guide.md) — extract exact UI transition frames with `ffmpeg` and write a clean walkthrough.

---

## Quality Rules

Every workflow in this repository follows strict rules (enforced in CI):
- **No ChatGPT-2023 fluff** — if pasting text into an ordinary chat works just as well, it does not belong here.
- **Synthetic samples included** — every recipe runs on bundled fixtures in [`examples/`](examples/) or public URLs.
- **Verified output, no fake benchmarks** — real command output and honest caveats only.

Want to share a workflow you actually run? See [CONTRIBUTING.md](CONTRIBUTING.md) (takes ~2 minutes).
