# Turn a Screen Recording into a Step-by-Step Guide with Screenshots

> Feed Antigravity a screen recording and get a clean Markdown walkthrough with exact frames extracted locally via `ffmpeg`.

**Surface:** App, CLI · **Tested:** 2026-12-27, macOS

## 1. Result

![Extracted frames from demo-walkthrough.mp4](../../assets/video-to-guide-strip.png)

Running the workflow on the 6-second synthetic sample video produces `output/guide.md` and three cropped PNG screenshots extracted at each transition:

```text
Input video: demo-walkthrough.mp4 (6.0s, 960x540)
Frames extracted:
  output/frames/step-1.png  (at 00:00:00.5, 42.7 KB) -> "Step 1: Open Settings"
  output/frames/step-2.png  (at 00:00:02.5, 56.0 KB) -> "Step 2: Enable Weekly Sync"
  output/frames/step-3.png  (at 00:00:04.5, 59.8 KB) -> "Step 3: Click Save & Verify"
Guide written: output/guide.md (3 steps, all image paths verified)
```

## 2. You need

- Sample recording: [`examples/screen-recording-to-step-by-step-guide/demo-walkthrough.mp4`](../../examples/screen-recording-to-step-by-step-guide/demo-walkthrough.mp4)
- `ffmpeg` installed locally (`brew install ffmpeg` on macOS, `apt install ffmpeg` on Ubuntu)
- Antigravity App or CLI with multimodal video reading enabled

## 3. Prompt

```text
Goal: Convert a local screen recording into a step-by-step Markdown guide with real screenshots.
Input: ./examples/screen-recording-to-step-by-step-guide/demo-walkthrough.mp4
Output:
- ./output/frames/step-1.png, step-2.png, ... (one crisp frame per distinct UI step)
- ./output/guide.md (numbered steps with short action instructions and relative image links)

Rules:
- Read the video directly to identify the exact timestamp of each distinct UI change.
- Extract frames locally using `ffmpeg -ss <timestamp> -i <video> -frames:v 1 <out.png>`.
- Keep instructions concrete and concise (1–2 sentences per step).
- Never modify or delete the original video file.

Check:
Verify that every image referenced in ./output/guide.md exists on disk and is non-empty, then print a table of timestamps, filenames, and file sizes.
```

## 4. Verify it

1. Check that `./output/frames/` contains 3 non-empty PNGs (`step-1.png` through `step-3.png`).
2. Open each extracted PNG to confirm it landed cleanly on the right step rather than mid-transition.
3. Preview `./output/guide.md` in your editor to verify all relative image links render.

## 5. Limits and safety

- Very long recordings (>10 minutes) should be split into chapters or sampled at a lower FPS first to stay within video context limits.
- Blur or crop sensitive data (API keys, emails, customer names) before sharing the generated PNGs outside your team.
- Undo is trivial: delete `./output/`.

## 6. Make it yours

- Add `--audio` / speech transcription so spoken narration in a Loom or QuickTime recording becomes the draft prose for each step.
- Export to Notion or Confluence Markdown format with callout blocks for warnings.
- Generate an animated GIF clip (`3–5s`) for complex drag-and-drop steps instead of a still frame.
