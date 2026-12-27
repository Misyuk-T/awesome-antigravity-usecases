# Turn a CSV File into an Interactive HTML Dashboard

> Point Antigravity at a local CSV file and get one offline HTML report with working filters, charts, and script-verified totals.

**Surface:** App, CLI · **Tested:** 2026-12-27, macOS

## 1. Result

![Interactive HTML dashboard generated from saas-orders-2026.csv](../../assets/csv-dashboard-demo.gif)

Running the prompt on the 60-row synthetic sample produces a single standalone `output/dashboard.html` file (zero external CDN dependencies) plus a console verification check matching the raw CSV:

```text
Rows processed: 60
Total revenue:  $12,110
By region:      LATAM $3,525 | Europe $3,326 | North America $2,729 | APAC $2,530
By plan:        Team $9,950 | Pro $1,580 | Starter $580
Dashboard check: embedded totals match CSV exactly (0 diff)
```

Open `output/dashboard.html` in any browser to filter by region, plan, or channel and watch KPI cards, bar charts, and the sortable table update instantly.

## 2. You need

- Sample dataset: [`examples/csv-to-interactive-html-dashboard/saas-orders-2026.csv`](../../examples/csv-to-interactive-html-dashboard/saas-orders-2026.csv)
- Python 3 (for reconciling totals against the raw CSV)
- Any modern browser to open the generated HTML file

## 3. Prompt

```text
Goal: Build a single self-contained interactive HTML dashboard from a local CSV file.
Input: ./examples/csv-to-interactive-html-dashboard/saas-orders-2026.csv
Output: ./output/dashboard.html (works completely offline, no external CDN scripts)

Include:
- Top KPI cards: total revenue, order count, average order value, total seats
- Interactive dropdown filters for region, plan, and channel (all charts and KPIs update live)
- Monthly revenue bar chart and revenue-by-plan breakdown using inline SVG
- Sortable data table of matching rows

Rules:
- Never modify the source CSV.
- Do not hardcode aggregated numbers separately from the embedded JSON data; compute all KPIs dynamically from the parsed rows.

Check:
Run a Python script against the raw CSV to print row count, total revenue, and totals by region and plan, then confirm the dashboard's initial unfiltered totals match 100%.
```

## 4. Verify it

1. Open `output/dashboard.html` with Wi-Fi turned off — all charts and filters should still render cleanly.
2. Confirm unfiltered totals match the sample ground truth (`60` rows, `$12,110` total revenue, LATAM `$3,525`, Team `$9,950`).
3. Filter by `Plan = Starter` and verify revenue updates to `$580`.

## 5. Limits and safety

- Embedding raw rows directly in HTML works smoothly up to ~10,000 rows; for larger datasets, pre-aggregate in Python first so the browser stays fast.
- Everything runs locally; no CSV data is uploaded to third-party charting or BI services.
- Undo is trivial: delete `./output/dashboard.html`.

## 6. Make it yours

- Add a date-range slider for multi-year datasets.
- Add a "Download filtered CSV" button inside the HTML report for non-technical teammates.
- Drop in a bank export CSV and group expenses by merchant category instead of SaaS plans.
