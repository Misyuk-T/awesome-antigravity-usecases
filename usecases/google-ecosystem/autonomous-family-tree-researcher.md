# Autonomous Family Tree Researcher

Let Antigravity work in the background while you go for a walk. It reads messy local family letters, photo captions, and hard-to-read cursive parish register scans, and when you point it at public open-source genealogy archives (such as digitized church books or regional registers), it extracts names, dates, and family links into one clickable offline HTML tree.

![Interactive family tree demo](../../assets/family-tree-demo.gif)

*Live recording of an interactive family tree UI built with the same source-cited node structure.*

## Why it is worth running

Genealogy stalls because reading faded handwriting and cross-checking 5 different documents takes hours. Instead of silently guessing when two records disagree (for example, a 1932 passport vs a 1933 parish entry), the agent keeps both quotes side by side with a visible red conflict badge so you stay the final judge.

## Copy-paste prompt

Open the `examples/autonomous-family-tree-researcher` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/autonomous-family-tree-researcher/PROMPT.md](../../examples/autonomous-family-tree-researcher/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/autonomous-family-tree-researcher/](../../examples/autonomous-family-tree-researcher/)

- Reads all 5 sample files (including the simulated cursive parish scan)
- Builds 12 distinct people across 4 generations (keeping same-name relatives separate)
- Flags Petro Kovalenko's birth year conflict (1931 vs 1932 vs 1932/33) with a red badge and side-by-side quotes
- Every node and edge cites its exact filename and verbatim quote

## Use it on your own data

Drop your own scanned letters, cursive parish photos (.jpg, .png, .pdf), and Gmail exports into one folder, or add public archive URLs to the Input line so Antigravity can scan open records autonomously while you are away. Keep personal family files local.
