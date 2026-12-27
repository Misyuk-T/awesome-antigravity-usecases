# Copy-paste prompt (car-size-comparator)

Open the `examples/car-size-comparator` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Build an interactive offline HTML car-size comparator that overlays scaled side silhouettes of candidate vehicles and checks whether each car fits my garage with enough door-opening space.
Input: ./cars.json and ./my-garage.txt in this folder (for your own search, replace with your candidate models and real tape-measured garage dimensions). Ignore README.md and PROMPT.md. Do not modify any input file.
Output: ./output/car-size-comparator.html (single self-contained offline HTML file with inline SVG, CSS, and JS, no external assets).

Rules:
- Draw all vehicles to one shared millimeter-to-pixel scale, aligned at the ground line and front bumper, inside a dashed box representing the garage length and ceiling height.
- Let the user toggle each vehicle layer on or off and compare length, width with mirrors, body width, height, wheelbase, and ground clearance.
- Compute four checks for every vehicle from my-garage.txt: interior length margin, ceiling height clearance, mirror clearance through the garage door frame (checking width_mirrors_folded_mm before recommending folded mirrors), and driver-side door opening space after leaving the stated passenger-side gap.
- Mark each car clearly as PASS, TIGHT (only if folding mirrors is verified by width_mirrors_folded_mm), or FAIL with the exact millimeter deficit.
- Never invent or round away missing dimensions; flag any missing spec as "missing spec".

Check:
Print a verification table showing each car's length margin, height margin, unfolded and folded mirror gaps, driver-door opening space in mm, and PASS/TIGHT/FAIL verdict.
```
