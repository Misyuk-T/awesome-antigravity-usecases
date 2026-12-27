# Grandma's Handwritten Cookbook

Feed Antigravity a folder of photographed handwritten family recipe cards. It generates a print-ready HTML book with the original untouched card photo on the left page and a clean, verbatim typed transcription on the right page. Whenever a digit or word is faded or smudged, it refuses to hallucinate an amount and inserts a bright [faded, check original] marker for a family member to verify.

![Grandma's Cookbook side-by-side spread preview](../../assets/grandmas-cookbook-preview.png)

*Scan by SJGW on [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Pound_cake_recipe_card_-_Handwritten_2024-05-21_103943_page_1.jpg), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (not covered by this repo's MIT license).*

## Why it is worth running

Standard OCR silently guesses smeared numbers (turning 3 cups of flour into 8 cups) and strips away personal notes. Keeping the original scan beside the typed text and flagging uncertain spots turns a messy shoebox of cards into a real family heirloom.

## Copy-paste prompt

Open the `examples/grandmas-cookbook` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/grandmas-cookbook/PROMPT.md](../../examples/grandmas-cookbook/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/grandmas-cookbook/](../../examples/grandmas-cookbook/)

- Places the untouched scan on the left and verbatim typed recipe on the right (including 'shake out loose flour')
- Flags the faded flour quantity visibly as [faded, check original] instead of guessing
- Prints a review list of every card and every flagged marker

## Use it on your own data

Drop photos of your own handwritten recipe cards (.jpg, .png, .heic) into a local folder and run the exact same prompt. Open the resulting HTML in Chrome and press Print -> Save as PDF to print a physical family book.
