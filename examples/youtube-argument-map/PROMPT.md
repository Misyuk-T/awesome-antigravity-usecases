# Copy-paste prompt (youtube-argument-map)

Open this folder in Google Antigravity and paste the prompt below:

```text
Goal: Compare competing YouTube transcripts on the same topic and map where creators agree vs. directly contradict each other.
Input: ./examples/youtube-argument-map/*.txt
Output: ./output/argument-map.md

Rules:
- Do NOT write a generic summary of each video one by one.
- Group claims by specific decision or technique (e.g., WDT tools, paper filters, pre-infusion).
- Every single claim MUST cite [Channel HH:MM] from the input files.
- If a channel didn't mention a topic, leave it out, never guess their stance.
- Highlight blind-test or measured evidence separately from pure opinion.

Check:
Verify that every timestamp in ./output/argument-map.md appears verbatim in the source transcripts.
```
