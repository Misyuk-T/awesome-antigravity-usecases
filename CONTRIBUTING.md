# Contributing to Awesome Antigravity Use Cases

We welcome practical, creative, non-boring Google Antigravity workflows that anyone can run in minutes.

## What makes a strong recipe

1. A real personal or technical problem (not generic summaries or toy hello-world demos).
2. A self-contained sample folder in `examples/<slug>/` using synthetic data or properly licensed media (no personal PII).
3. A standalone copy-paste prompt in `examples/<slug>/PROMPT.md` using the `Goal / Input / Output / Rules / Check` structure with paths relative to `examples/<slug>/`.
4. A recipe page in `usecases/<category>/<slug>.md` whose `text` prompt block matches `examples/<slug>/PROMPT.md` byte for byte.
5. Explicit safety boundaries (read-only on input files, drafts only, no automatic sending or deleting).

## Automated CI checks

Every pull request runs `.github/workflows/check-links.yml`, which verifies:

- Zero broken relative links or image paths in Markdown files.
- Clean ASCII typography in Markdown (no em dashes, no middle dots, no curly quotes).
- Exact synchronization between every `examples/<slug>/PROMPT.md` and its `usecases/*/<slug>.md` recipe.

## Submitting

1. Add your sample folder under `examples/<slug>/` with `README.md`, `PROMPT.md`, and sample inputs.
2. Add your recipe page under `usecases/google-ecosystem/` or `usecases/personal-life/`.
3. Add one row to the table and one showcase entry in `README.md`.
4. Open a pull request.
