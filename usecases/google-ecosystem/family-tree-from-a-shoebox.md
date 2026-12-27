# Family tree from a shoebox of scans and emails

> Drop messy family letters, photo captions, and Drive/Gmail notes into one folder and get a clickable family tree where every link cites its source — and date conflicts stay visible.

**Surface:** App, CLI · **Fixture verified:** 2026-12-27, macOS *(sample archive verified locally; preview rendered from generated HTML)*

## 1. Result

![Interactive Kovalenko family tree with source evidence and flagged 1931 vs 1932 conflict](../../assets/family-tree-demo.gif)

Running the prompt on the four synthetic Kovalenko family files (`examples/family-tree-from-a-shoebox/`, skipping `README.md`) maps **12 people across 4 generations**, cites every edge, and catches both planted puzzles plus the two-Mykolas trap:

```text
Files read:  4 (1968-letter-from-aunt-olena.txt, 1974-passport-extract-petro.txt,
                2019-cousin-email-thread.txt, photo-back-notes.txt)
People:      12 (Mariia & Stepan -> Petro, Hanna, Uncle Mykola -> Nadia, Larysa,
                 Mykola [b. 1958] -> Daryna; plus spouses Vira & Stefania, Aunt Olena)
Conflicts:   1 -> Petro Kovalenko birth year:
                  • 1931 (1968-letter-from-aunt-olena.txt)
                  • 3 February 1932 (1974-passport-extract-petro.txt)
Trap caught: Kept Uncle Mykola (Winnipeg, married Stefania) separate from
             Hanna's son Mykola (born 1958, "baby Mykolka").
```

## 2. You need

- Sample archive: [`examples/family-tree-from-a-shoebox/`](../../examples/family-tree-from-a-shoebox/) *(the Kovalenko family is invented; the output isn't)*
- Any modern browser to open the generated `output/family-tree.html`

<details>
<summary>Connecting your real Google Drive &amp; Gmail instead of the sample</summary>

1. Put scanned letters, passport photos, and handwritten notes into one local folder (or connect Google Drive / Gmail read-only via Antigravity Workspace plugins).
2. Use the synthetic sample with cloud-backed agents. For private family archives, check where your selected model processes files before sharing them, or use a local-only runtime if the data must stay on your machine.

</details>

## 3. Prompt

```text
Goal: Build a warm, clickable offline HTML family tree from a messy folder of family letters, photo captions, and emails.
Input: ./examples/family-tree-from-a-shoebox/*.txt (skip README.md)
Output: ./output/family-tree.html

Rules:
- Read every .txt file in the folder. Never invent a person, date, or relationship not stated in the files.
- Every person and every relationship edge MUST cite the exact filename and verbatim quote that proves it.
- When two documents disagree on a date or fact, NEVER pick a winner silently — display a visible red conflict badge and show both source quotes side by side.
- Watch out for relatives who share the same first name across generations; keep them as distinct nodes with birth years or parent links.
- Design the HTML like a warm paper archive (parchment background, serif headings, clickable side drawer for source quotes), not a dark dashboard.

Check:
Print a summary of files read, total people, every flagged conflict, and confirm zero nodes lack a source citation.
```

## 4. Verify it

1. Click **Petro Kovalenko** and confirm both birth dates (`1931` from Aunt Olena's 1968 letter and `3 February 1932` from the 1974 passport extract) appear side by side.
2. Click **Uncle Mykola** and confirm he is linked to **Stefania** in Winnipeg via `photo-back-notes.txt` ("Mykola and Stefa?") and `2019-cousin-email-thread.txt`.
3. Confirm Hanna's son **Mykola (b. 1958)** is a separate node, not merged with Uncle Mykola.

## 5. Limits and safety

- **What to watch for:** Without an explicit "watch out for shared first names" rule, models can merge Uncle Mykola (in Canada) with Hanna's son Mykola (born 1958), or silently pick `1932` from the passport and drop Aunt Olena's `1931` letter. Keeping both guards in the prompt prevents both mistakes.
- Real family archives contain living relatives' birth dates and addresses — keep the generated HTML private and never commit real personal scans to public GitHub repos.
- Undo is trivial: delete `./output/family-tree.html`.

## 6. Make it yours

- Add a family timeline view sorting every dated photo and letter chronologically alongside historical events.
- Export the verified tree to standard `GEDCOM` format so you can import it into Ancestry, MyHeritage, or Gramps.
- Attach short voice recordings of grandparents telling a story so clicking a person plays their voice.
