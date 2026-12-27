<div align="center">

# awesome-antigravity-usecases

**Real things Google Antigravity can do on your machine.**  
Local files, scripts, browser checks, scheduled cleanups, and standalone artifacts. No "write me an email" prompts.

[![Links & Structure](https://github.com/Misyuk-T/awesome-antigravity-usecases/actions/workflows/check-links.yml/badge.svg)](https://github.com/Misyuk-T/awesome-antigravity-usecases/actions/workflows/check-links.yml)
&nbsp;
[Browse recipes](#recipes) · [Try a sample](examples/) · [Add yours](CONTRIBUTING.md)

<br>

<img src="assets/csv-dashboard-demo.gif" alt="Offline HTML dashboard generated from a local CSV file with live working filters" width="820">

<sub>Built locally from <code>examples/csv-to-interactive-html-dashboard/saas-orders-2026.csv</code> — one offline HTML file, zero external CDNs, totals checked against the raw CSV.</sub>

</div>

<br>

Most "AI use case" repos are just text prompts you could paste into any chat box. Everything here actually needs an agent with access to your folders, terminal, or scheduler — and ships with synthetic sample files in [`examples/`](examples/) so you can run it in 2 minutes without touching private data.

## Recipes

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="usecases/content-and-visuals/csv-to-interactive-html-dashboard.md">
        <img src="assets/csv-dashboard-preview.png" alt="Interactive HTML dashboard preview" width="100%">
      </a>
      <br><br>
      <strong><a href="usecases/content-and-visuals/csv-to-interactive-html-dashboard.md">CSV file → offline HTML dashboard</a></strong><br>
      <code>App, CLI</code> · Turns a raw CSV into one interactive HTML file you can email or open offline, with totals reconciled by a script.
    </td>
    <td width="50%" valign="top">
      <a href="usecases/files-and-docs/receipts-folder-to-expense-spreadsheet.md">
        <img src="assets/invoice-sample-preview.png" alt="Synthetic PDF invoice fixture" width="100%">
      </a>
      <br><br>
      <strong><a href="usecases/files-and-docs/receipts-folder-to-expense-spreadsheet.md">Folder of PDF invoices → reconciled spreadsheet</a></strong><br>
      <code>App, CLI</code> · Extracts vendor, date, currency and total from a folder of PDFs, flags duplicates, and keeps USD/EUR totals separate.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="usecases/content-and-visuals/screen-recording-to-step-by-step-guide.md">
        <img src="assets/video-to-guide-strip.png" alt="Extracted frames from a screen recording" width="100%">
      </a>
      <br><br>
      <strong><a href="usecases/content-and-visuals/screen-recording-to-step-by-step-guide.md">Screen recording → Markdown guide with frames</a></strong><br>
      <code>App, CLI</code> · Finds each UI step in a video, extracts crisp PNGs locally with <code>ffmpeg</code>, and writes a clean walkthrough.
    </td>
    <td width="50%" valign="top">
      <pre>Scanned: 6 files
Moved to _to-review-2026-12-27/: 3
  old-app-installer.dmg (45d)
  old-tool-setup.pkg    (45d)
  report (1).pdf        (duplicate)
Deleted: 0  |  Undo script ready</pre>
      <strong><a href="usecases/scheduled-automations/weekly-downloads-folder-cleanup.md">Weekly Downloads cleanup (with full undo)</a></strong><br>
      <code>App /automation</code> · Moves old installers and exact duplicates into a review folder and writes a rollback script. Never deletes files.
    </td>
  </tr>
</table>

## Quick index

| Task | Input → Output | Surface | Sample included |
|---|---|---|---|
| [PDF invoices to spreadsheet](usecases/files-and-docs/receipts-folder-to-expense-spreadsheet.md) | 5 PDFs → `.xlsx` + duplicates report | App, CLI | [`5 synthetic PDFs`](examples/receipts-folder-to-expense-spreadsheet/) |
| [CSV to interactive dashboard](usecases/content-and-visuals/csv-to-interactive-html-dashboard.md) | `.csv` → standalone `dashboard.html` | App, CLI | [`60-row CSV`](examples/csv-to-interactive-html-dashboard/) |
| [Screen recording to guide](usecases/content-and-visuals/screen-recording-to-step-by-step-guide.md) | `.mp4` → `guide.md` + PNG frames | App, CLI | [`6s demo video`](examples/screen-recording-to-step-by-step-guide/) |
| [Weekly Downloads cleanup](usecases/scheduled-automations/weekly-downloads-folder-cleanup.md) | messy folder → review dir + `undo.sh` | App (`/automation`) | [`setup-sample.sh`](examples/weekly-downloads-folder-cleanup/) |

## How to add yours

Got a workflow you actually run in Antigravity? Drop a synthetic sample in `examples/<slug>/`, write a short recipe using the 6-section format in [CONTRIBUTING.md](CONTRIBUTING.md), and open a PR. CI checks links and structure automatically.
