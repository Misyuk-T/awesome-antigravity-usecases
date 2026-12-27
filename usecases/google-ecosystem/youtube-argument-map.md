# Compare competing YouTube tutorials into one argument map

> Feed Antigravity transcripts from competing YouTube channels and see where experts actually agree, where they fight, and the exact timestamp behind every claim.

**Surface:** App, CLI · **Fixture verified:** 2026-12-27, macOS *(sample transcripts and timestamps verified locally)*

## 1. Result

Running the prompt on the three synthetic espresso transcripts in `examples/youtube-argument-map/` separates consensus from real disagreements instead of giving a generic summary:

```text
AGREE (2+ channels)
- Pre-infusion (6–10s at low pressure) improves washed light roasts
  [BeanLab 04:45, CounterBarista 03:30]

DISAGREE
- WDT needle tools
  • BeanLab [01:12]: Mandatory even on $1,000 grinders
  • CounterBarista [00:55]: Mostly ritual on flat burrs; a vertical tap works
  • ExtractionNotes [02:18]: Blind test won only on conical burrs, tie on 64mm flat
- Bottom paper filters
  • BeanLab [08:20]: Skip unless pulling 1:3 turbo shots (strips body)
  • CounterBarista [06:15]: Best cheap upgrade (higher extraction, cleaner cup)
  • ExtractionNotes [05:40]: +1.2% yield, but 4/10 blind tasters preferred heavier texture
- RDT water spritzing
  • BeanLab [11:05]: Grind temperature matters more than RDT spritzing
  • CounterBarista [09:40]: Always spritz once with RDT water to kill static retention
```

## 2. You need

- Sample transcripts: [`examples/youtube-argument-map/`](../../examples/youtube-argument-map/)
- No accounts or API keys needed for the sample

<details>
<summary>Using real YouTube videos instead of the sample</summary>

1. Paste 5–10 YouTube URLs directly into the prompt (or download transcripts locally with `yt-dlp --write-auto-sub --skip-download`).
2. Keep each transcript file named after the channel so citations stay readable.

</details>

## 3. Prompt

```text
Goal: Compare competing YouTube transcripts on the same topic and map where creators agree vs. directly contradict each other.
Input: ./examples/youtube-argument-map/*.txt
Output: ./output/argument-map.md

Rules:
- Do NOT write a generic summary of each video one by one.
- Group claims by specific decision or technique (e.g., WDT tools, paper filters, pre-infusion).
- Every single claim MUST cite [Channel HH:MM] from the input files.
- If a channel didn't mention a topic, leave it out — never guess their stance.
- Highlight blind-test or measured evidence separately from pure opinion.

Check:
Verify that every timestamp in ./output/argument-map.md appears verbatim in the source transcripts.
```

## 4. Verify it

1. Confirm WDT needles appear under `Disagree` with all three distinct stances (`BeanLab`, `CounterBarista`, `ExtractionNotes`).
2. Confirm pre-infusion appears under `Agree` with both timestamps (`04:45` and `03:30`).
3. Confirm no invented channel names or timestamps appear.

## 5. Limits and safety

- **What to watch for:** Without an explicit "do not summarize video by video" rule, models tend to write polite book reports that smooth over real contradictions. Forcing an explicit `Disagree` section keeps conflicts visible.
- Auto-generated YouTube captions frequently mangle brand names and numbers ("64mm" becomes "64 am"), so sanity-check any surprising number at the linked timestamp.

## 6. Make it yours

- Run it on 8 car-review videos before buying a used car to isolate which reliability complaints repeat across independent mechanics.
- Run it on conflicting running-shoe or camera reviews and filter out sponsored segments first.
- Output an interactive HTML comparison matrix where clicking any claim jumps straight to the YouTube timestamp.
