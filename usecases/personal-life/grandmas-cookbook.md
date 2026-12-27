# Turn faded vintage recipe cards into a printable family book

> Feed Antigravity scans or phone photos of old family recipe cards and get a clean, printable side-by-side book that keeps the original card next to the typed text — and flags faded numbers instead of guessing.

**Surface:** App, CLI · **Fixture verified:** 2026-12-27, macOS *(real Wikimedia Commons vintage scan + side-by-side book layout)*

## 1. Result

![Real vintage Pound Cake recipe card beside the clean typed cookbook page with faded flour quantity flagged](../../assets/grandmas-cookbook-preview.png)

Expected result for the real vintage scan (`examples/grandmas-cookbook/01-pound-cake-b-tate.jpg`): produces `output/cookbook.html` (ready to print or save as PDF) with the original card beside the transcription and the naturally faded flour amount explicitly flagged:

```text
Cards processed: 1 (01-pound-cake-b-tate.jpg — "POUND CAKE", B. Tate)
Readable fields: 1 lb. pure butter, 1 lb XXX sugar, 6 large eggs (3 at a time),
                 1/3 c pineapple juice, 350° oven for 1 hour
Flagged faded:   1 -> "[faded — check original] c flour"
```

## 2. You need

- Sample vintage card: [`examples/grandmas-cookbook/01-pound-cake-b-tate.jpg`](../../examples/grandmas-cookbook/01-pound-cake-b-tate.jpg) (real scan from Wikimedia Commons, CC BY-SA 4.0)
- Any modern browser to print or export `output/cookbook.html` to PDF

## 3. Prompt

```text
Goal: Transcribe scanned or photographed vintage family recipe cards into a printable side-by-side book.
Input: ./examples/grandmas-cookbook/*.jpg
Output: ./output/cookbook.html (print-ready with @media print page breaks, one recipe per spread)

Rules:
- Place the original card image on the left page and the clean typed recipe (ingredients, steps, author/notes) on the right page.
- Preserve personal wording verbatim ("1 lb XXX sugar", "6 large eggs, 3 at a time").
- NEVER guess faded, smudged, or illegible numbers or words. Mark them visibly as [faded — check original] instead of inventing an amount.
- Never modify the original image files.

Check:
List every card processed and every [faded — check original] marker so a family member can review only the uncertain spots.
```

## 4. Verify it

1. Confirm oven temperature (`350°`), bake time (`1 hour`), and original ingredient phrasing match the vintage card verbatim.
2. Confirm the faded flour amount is marked `[faded — check original]` instead of silently guessing "2 c flour" or "3 c flour".
3. Hit Cmd+P / Ctrl+P in the browser to verify the print layout keeps each card + recipe together on one spread.

## 5. Limits and safety

- **What to watch for:** Without an explicit "never guess" rule, vision models tend to invent a plausible baking quantity right over a faded digit. Flagging `[faded — check original]` forces a human to double-check the scan.
- Cursive or heavily faded ink from 1950s–1970s cards can still misread similar letters; keeping the original scan beside the text lets relatives spot mistakes in seconds.

## 6. Make it yours

- Add a family-story caption under each card ("Grandma baked this every autumn").
- Convert old cup/pound measurements into grams in a separate column without altering the original wording.
- Combine with Google Drive scans so relatives can drop new phone photos into a shared folder and rebuild the PDF before holidays.
