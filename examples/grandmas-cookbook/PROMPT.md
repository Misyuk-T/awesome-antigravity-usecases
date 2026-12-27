# Copy-paste prompt (grandmas-cookbook)

Open this folder in Google Antigravity and paste the prompt below:

```text
Goal: Transcribe scanned or photographed vintage family recipe cards into a printable side-by-side book.
Input: ./examples/grandmas-cookbook/*.jpg
Output: ./output/cookbook.html (print-ready with @media print page breaks, one recipe per spread)

Rules:
- Place the original card image on the left page and the clean typed recipe (ingredients, steps, author/notes) on the right page.
- Preserve personal wording verbatim ("1 lb XXX sugar", "6 large eggs, 3 at a time").
- NEVER guess faded, smudged, or illegible numbers or words. Mark them visibly as [faded, check original] instead of inventing an amount.
- Never modify the original image files.

Check:
List every card processed and every [faded, check original] marker so a family member can review only the uncertain spots.
```
