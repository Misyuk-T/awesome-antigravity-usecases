# Personal Driving Exam Trainer

Ask Antigravity to take the official public driving-theory question bank for your country or state (DMV, DVSA, or local service center open questions) and build you a clean, zero-ad offline HTML trainer. It quizzes you by topic, explains every wrong answer with the official rule reference, and automatically queues missed questions for spaced-repetition drilling.

![Personal Driving Exam Trainer preview](../../assets/driving-exam-trainer.png)

*Real production example built with the same architecture (PDR Trener, Ukrainian road-rules edition). The sample prompt generates an offline English trainer from official-questions.json.*

## Why it is worth running

Most free driving-test websites bury public government questions under popups, paywalls, and timers. Generating your own local HTML trainer takes one prompt, saves progress in localStorage, and focuses purely on the rules you actually miss.

## Copy-paste prompt

Open the `examples/driving-exam-trainer` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/driving-exam-trainer/PROMPT.md](../../examples/driving-exam-trainer/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/driving-exam-trainer/](../../examples/driving-exam-trainer/)

- Loads all 8 questions from official-questions.json across 8 road-rule topics
- Shows instant feedback with explanation and official handbook section reference
- Tracks score and missed topics in localStorage and offers a one-click 'Drill missed questions' mode

## Use it on your own data

Point the Input line to your country's official public driving handbook PDF or open question bank URL/JSON (for example your local DMV, DVSA, or traffic service center open catalog) and let Antigravity parse it into the same schema.
