# Copy-paste prompt (family-tree-from-a-shoebox)

Open this folder in Google Antigravity and paste the prompt below:

```text
Goal: Build a warm, clickable offline HTML family tree from a messy folder of family letters, photo captions, and emails.
Input: ./examples/family-tree-from-a-shoebox/*.txt (skip README.md)
Output: ./output/family-tree.html

Rules:
- Read every .txt file in the folder. Never invent a person, date, or relationship not stated in the files.
- Every person and every relationship edge MUST cite the exact filename and verbatim quote that proves it.
- When two documents disagree on a date or fact, NEVER pick a winner silently, display a visible red conflict badge and show both source quotes side by side.
- Watch out for relatives who share the same first name across generations; keep them as distinct nodes with birth years or parent links.
- Design the HTML like a warm paper archive (parchment background, serif headings, clickable side drawer for source quotes), not a dark dashboard.

Check:
Print a summary of files read, total people, every flagged conflict, and confirm zero nodes lack a source citation.
```
