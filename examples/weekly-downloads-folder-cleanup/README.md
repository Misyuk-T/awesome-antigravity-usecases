# Sample: a fake Downloads folder

Test data for [Clean Up Your Downloads Folder Every Week, with Undo](../../usecases/scheduled-automations/weekly-downloads-folder-cleanup.md).

## Run

From this folder:

```bash
./setup-sample.sh
```

It creates `/tmp/sample-downloads`. To use another location, pass the path: `./setup-sample.sh /tmp/my-test`. The script stops if the folder already exists.

## What should happen

| File | Age | Expected |
| --- | --- | --- |
| `old-app-installer.dmg` | 45 days | Moves (old installer) |
| `old-tool-setup.pkg` | 45 days | Moves (old installer) |
| `report (1).pdf` | 30 days | Moves (copy of `report.pdf`) |
| `report.pdf` | 30 days | Stays (the copy that is kept) |
| `meeting-notes.txt` | today | Stays (recent) |
| `budget-draft.csv` | today | Stays (recent) |

All files are tiny fakes. The installers cannot be run, and the PDFs are placeholders that may not open in a viewer.

Ages are counted from the day you run the script. To start over, remove the sample folder and run it again.
