# Contributing a Use Case

We accept practical, reproducible Google Antigravity workflows that solve real problems a plain chat window cannot handle on its own.

## Rules

1. **Must use real Antigravity capabilities** — local files, terminal/CLI, browser agent, `/automation` schedules, multimodal file reading, or standalone artifacts. Plain ChatGPT-style text prompts are rejected.
2. **Must include a synthetic sample** in `examples/<slug>/` (or point to an always-available public URL) so any reader can reproduce the workflow without uploading private data.
3. **Include verifiable sample output** — state honestly whether the output comes from running the prompt in Antigravity or from verifying the fixture locally, plus the date, OS, and surface (`App`, `IDE`, or `CLI`). Never invent "time saved" numbers or unverified failure stories.
4. **Follow the 6-section template** (checked automatically in CI):
   - `## 1. Result`
   - `## 2. You need`
   - `## 3. Prompt`
   - `## 4. Verify it`
   - `## 5. Limits and safety`
   - `## 6. Make it yours`
5. **Stay safe** — no `--dangerously-skip-permissions`, no unattended credential/payment flows, no scraping behind logins, and always state how to undo changes.

## Quick PR checklist

- [ ] File placed in `usecases/<category>/<slug>.md` with a searchable title
- [ ] Synthetic input placed in `examples/<slug>/`
- [ ] Prompt ran cleanly on the sample input
- [ ] Added a short entry or link in `README.md`
