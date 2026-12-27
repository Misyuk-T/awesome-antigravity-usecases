# Copy-paste prompt (grandmas-cookbook)

Open the `examples/grandmas-cookbook` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Transcribe photographed or scanned handwritten family recipe cards into a printable side-by-side HTML book.
Input: Every .jpg, .jpeg, .png, and .heic image in this folder (convert .heic copies to .jpg inside ./output). Ignore README.md and PROMPT.md. Do not modify any input image.
Output: ./output/cookbook.html (single print-ready HTML file with @media print page breaks, one recipe per two-page spread, no external assets).

Rules:
- Place the original untouched card image on the left page and the clean typed transcription (title, author, ingredients, method, notes) on the right page.
- Keep the author's personal wording, abbreviations, and side notes verbatim without rewriting or shortening steps.
- Whenever a number, unit, or word is faded, smudged, or illegible, write [faded, check original] in its place. Never guess an amount from similar recipes.
- Style every [faded, check original] marker so it stands out clearly on screen and on printed paper.

Check:
List every card filename processed, any file skipped or unreadable, and every [faded, check original] marker with the line where it appears so a family member can review only the uncertain spots.
```
