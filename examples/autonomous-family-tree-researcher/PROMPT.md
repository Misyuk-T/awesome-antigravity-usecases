# Copy-paste prompt (autonomous-family-tree-researcher)

Open the `examples/autonomous-family-tree-researcher` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Build a clickable offline HTML family tree from local family records, handwritten scan transcriptions, and optional public genealogy archive pages.
Input: Every .txt file in this folder (for your own archive, also include .jpg, .png, .pdf scans or public genealogy URLs). Ignore README.md and PROMPT.md. Do not modify any input file.
Output: ./output/family-tree.html (single self-contained offline file with inline CSS and JS, no external requests).

Rules:
- Read every input file completely. Never invent a person, date, or relationship not stated in the sources.
- Attach the exact source filename and verbatim quote to every person node and every relationship edge.
- When two sources disagree on a date or fact, do not pick a winner silently. Show a visible red conflict badge and display both source quotes side by side.
- Keep relatives who share the same first name across generations as separate nodes using birth years or parent links.
- For faded or hard-to-read cursive entries, keep the uncertainty visible instead of guessing.
- Design the page like a warm paper archive (parchment background, readable typography, clickable side drawer for source quotes).

Check:
Print the files read, total people, every flagged conflict with both source filenames, and confirm that zero nodes or edges lack a source citation.
```
