# Sample files for Autonomous Family Tree Researcher

Ready-to-run sample inputs for the [Autonomous Family Tree Researcher](../../usecases/google-ecosystem/autonomous-family-tree-researcher.md) recipe.

## Copy-paste prompt

Grab the ready-to-paste prompt in [PROMPT.md](PROMPT.md).

## Included sample files

- `1933-parish-register-scan-ocr.txt`
- `1968-letter-from-aunt-olena.txt`
- `1974-passport-extract-petro.txt`
- `2019-cousin-email-thread.txt`
- `photo-back-notes.txt`

## Expected result

- Reads all 5 sample files (including the simulated cursive parish scan)
- Builds 12 distinct people across 4 generations (keeping same-name relatives separate)
- Flags Petro Kovalenko's birth year conflict (1931 vs 1932 vs 1932/33) with a red badge and side-by-side quotes
- Every node and edge cites its exact filename and verbatim quote
