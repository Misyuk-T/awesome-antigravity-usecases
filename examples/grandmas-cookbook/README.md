# Sample Fixture: `grandmas-cookbook`

Real vintage scanned recipe card (`01-pound-cake-b-tate.jpg`, *Pound Cake, B. Tate*) sourced from [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Pound_cake_recipe_card_-_Handwritten_2024-05-21_103943_page_1.jpg) under **CC BY-SA 4.0**.

Notice the naturally faded digit right before `c flour` on line 1 (right column), a real-world OCR trap.

## Ground truth
- Must preserve every readable ingredient, temperature (`350°`), bake time (`1 hour`), and original wording (`1 lb XXX sugar`, `6 large eggs, 3 at a time`).
- Must flag the faded flour quantity as `[faded, check original]` instead of silently guessing a number.

## Ready-to-copy prompt

Open [`PROMPT.md`](PROMPT.md), copy the block, and paste it directly into Antigravity.
