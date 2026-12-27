# Turn stained handwritten family recipe cards into a printable book

> Feed Antigravity photos of handwritten family recipes and get a clean, printable side-by-side book that keeps the original card next to the typed text — and marks unreadable smudges instead of guessing.

**Surface:** App, CLI · **Fixture verified:** 2026-12-27, macOS *(sample stained card and side-by-side layout verified locally)*

## 1. Result

![Original stained handwritten recipe card beside the clean typed page](../../assets/grandmas-cookbook-preview.png)

Running the prompt on the synthetic stained recipe card produces `output/cookbook.html` (ready to print or save as PDF) with the original photo beside the transcription and the coffee smudge explicitly flagged:

```text
Cards processed: 1 (01-apple-sharlotka-1979.png)
Readable lines:  6
Flagged smudges: 1 -> "Pinch of cinnamon + [illegible — check original] tbsp butter on tin"
Notes preserved: "Antonivka best", "never open oven door first 25 min!!"
```

## 2. You need

- Sample stained card: [`examples/grandmas-cookbook/01-apple-sharlotka-1979.png`](../../examples/grandmas-cookbook/01-apple-sharlotka-1979.png)
- Any modern browser to print or export `output/cookbook.html` to PDF

## 3. Prompt

```text
Goal: Transcribe handwritten recipe card photos into a warm, printable side-by-side family cookbook.
Input: ./examples/grandmas-cookbook/*.png
Output: ./output/cookbook.html (print-ready with @media print page breaks, one recipe per spread)

Rules:
- Place the original card image on the left and the clean typed recipe (ingredients, steps, and margin notes) on the right.
- Preserve personal notes and quirks verbatim ("Antonivka best", "never open oven door first 25 min!!").
- NEVER guess smudged, faded, or illegible words or measurements. Mark them visibly as [illegible — check original] in amber highlight.
- Never modify the original image files.

Check:
List every card processed and every [illegible — check original] marker so a family member can review only the uncertain spots.
```

## 4. Verify it

1. Confirm the oven temperature (`180 C`), bake time (`35-40 min`), and margin notes match the card verbatim.
2. Confirm the coffee-smudged butter amount is marked `[illegible — check original]` instead of inventing "1 tbsp" or "2 tbsp".
3. Hit Cmd+P / Ctrl+P in the browser to verify the print layout keeps each card + recipe together on one page.

## 5. Limits and safety

- **What to watch for:** Without an explicit "never guess" rule, vision models tend to invent a plausible baking quantity right over a coffee stain. Highlighting `[illegible — check original]` in amber forces a human to check the scan.
- Cursive Cyrillic or older 1950s–1970s handwriting can still misread similar letters; keeping the original photo right next to the text lets relatives spot mistakes in seconds.

## 6. Make it yours

- Add a family-story caption under each card ("Grandma baked this every October in Lutsk").
- Convert old cup/glass measurements into grams in a separate collapsible column without altering the original wording.
- Combine with Google Drive scans so relatives can drop new phone photos into a shared folder and rebuild the PDF before holidays.
