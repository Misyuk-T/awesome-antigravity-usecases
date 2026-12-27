# Clean Up Your Downloads Folder Every Week, with Undo

> A messy Downloads folder goes in; a dated review folder, an undo script, and a short summary come out.

**Surface:** App (`/automation`) · **Tested:** 2026-12-27, macOS

## 1. Result

On the sample folder, three of six files moved:

```text
Downloads cleanup: 2026-12-27
Folder: /tmp/sample-downloads-test
Scanned: 6 files
Moved to _to-review-2026-12-27/: 3
  old-app-installer.dmg  (installer, 45 days old)
  old-tool-setup.pkg  (installer, 45 days old)
  report (1).pdf  (duplicate of report.pdf, 30 days old)
Left in place: 3
  budget-draft.csv  (0 days old)
  meeting-notes.txt  (0 days old)
  report.pdf  (30 days old)
Deleted: 0
Undo: bash undo-2026-12-27.sh
```

Running the undo script:

```text
restored: old-app-installer.dmg
restored: old-tool-setup.pkg
restored: report (1).pdf
```

This output comes from a shell test of the prompt's file rules on the sample, not from an `/automation` run in the App. Your agent's wording may differ.

## 2. You need

- The Antigravity App. [`/automation`](https://antigravity.google/docs/commands/automation/) runs in the App and on the Web, but Web automations run in the cloud and cannot reach your local Downloads folder.
- A computer that is awake and connected at the scheduled time.
- The [sample folder](../../examples/weekly-downloads-folder-cleanup/) for a safe first run.
- Bash, to run the undo script.

## 3. Prompt

Create the sample folder, then paste this:

```text
/automation Every Monday at 10:00, run the cleanup below.

Goal: Tidy a downloads folder without deleting anything.

Input: /tmp/sample-downloads

Output:
- A folder _to-review-YYYY-MM-DD/ inside the input folder, using today's date.
- A script undo-YYYY-MM-DD.sh next to it.
- A summary: files scanned, files moved (with reason and age in days), files left in place, "Deleted: 0", and the undo command.

Rules:
- NEVER delete or overwrite a file. Only move files into the review folder.
- Look only at files directly in the input folder. Skip subfolders, hidden files, links, and undo-*.sh scripts.
- Never touch a file modified in the last 14 days.
- Move only: (1) .dmg and .pkg files older than 14 days; (2) extra copies of identical, non-empty files (same SHA-256) older than 14 days. Keep the copy with the shortest name.
- If today's review folder or undo script already exists, add -2, -3, and so on to both names.
- Write the undo script BEFORE moving anything. It must work from any directory, quote every file name, never overwrite, and print "restored: <name>" or "skipped: <name>" for each file.
- If nothing qualifies, create nothing and say so.

Check before you report:
- Moved plus left in place equals scanned.
- No moved file was modified in the last 14 days.
- Every moved file has a line in the undo script, and "bash -n" passes on it.
- Do not run the undo script. Report any check that fails.
```

## 4. Verify it

1. Open the review folder. On the sample, it holds the two installers and `report (1).pdf`.
2. Check that `report.pdf`, `meeting-notes.txt`, and `budget-draft.csv` are still in place.
3. Run `bash /tmp/sample-downloads/undo-YYYY-MM-DD.sh` with your date. All three files should return.

## 5. Limits and safety

- A local schedule needs your machine on and awake. Turn on **Prevent sleep** in Settings > General > Application.
- Unattended runs deny anything that needs your approval. New automations start paused: click **Run Now** once, review the granted permissions, then turn it on.
- The prompt forbids touching files modified in the last 14 days. Age comes from the modification date, not the download date, so unzipped or copied files can look older.
- Undo restores moved files. If a name is taken again, that file stays in the review folder.
- The rules are instructions to an agent, not a locked program. Check the first few runs.
- No disk space is freed until you clear old review folders yourself.

## 6. Make it yours

- Change both `14 days` rules to `30 days` for a calmer cleanup.
- Add `.exe` and `.msi` to the installer list.
- Ask for the summary to be saved as a dated Markdown file, so you keep a history.

Before you switch to your real Downloads folder, change `Input` to its full path and do another **Run Now**.
