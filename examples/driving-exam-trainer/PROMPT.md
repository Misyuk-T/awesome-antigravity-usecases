# Copy-paste prompt (driving-exam-trainer)

Open the `examples/driving-exam-trainer` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Build an offline interactive HTML driving-theory exam trainer that quizzes me on road-rule questions, explains mistakes, and drills my weak topics.
Input: ./official-questions.json in this folder (for real exam prep, replace this with your country or state's official public question bank JSON, PDF, or open government URL). Ignore README.md and PROMPT.md. Do not modify any input file.
Sample: ./official-questions.json is a synthetic demo bank with fictional handbook references. Display a visible "Synthetic Demo" banner in the output HTML; remove that banner only when running on an official government bank.
Output: ./output/driving-exam-trainer.html (single self-contained offline HTML file with inline CSS and JS, no external requests).

Rules:
- Preserve every question, answer option, correct index, explanation, and source reference accurately without inventing new traffic rules.
- Show one question at a time with clickable options, immediate right/wrong feedback, and the exact explanation and source reference after answering.
- Save progress and missed question IDs in browser localStorage so I can close the tab and resume later.
- Include a "Drill missed questions" mode that repeats only questions I got wrong until I answer each one correctly twice in a row.
- Make the layout responsive for both phone and desktop screens.

Check:
Print the total questions loaded, distinct topics covered, and verify that every question has at least 2 options, a valid correct_index, and a non-empty explanation.
```
