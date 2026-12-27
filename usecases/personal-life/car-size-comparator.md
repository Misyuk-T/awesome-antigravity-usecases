# Car Size and Garage Fit Comparator

Before buying a car, give Antigravity 2 or 3 candidate models and your tape-measured garage or parking spot dimensions. It draws a true-to-scale SVG side-profile overlay aligned at the front bumper and ground line, then calculates exact mirror clearance through the door frame and how many millimeters you actually have left to open the driver's door inside.

![Car Size and Garage Fit Comparator preview](../../assets/car-size-comparator.png)

*Real production example built with the same scaled silhouette architecture (Avtopys / AboutCar size comparator, VW Golf 7 vs Toyota RAV4 XA50). The sample prompt generates an offline garage-fit comparator from cars.json and my-garage.txt.*

## Why it is worth running

Spec sheets list raw millimeters that are hard to picture in your head. A scaled overlay plus explicit door-opening math catches the expensive surprise before you sign (in the sample, a Tesla Model Y fits through the door with folded mirrors, but fails the 550 mm driver-door opening target by 61 mm).

## Copy-paste prompt

Open the `examples/car-size-comparator` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/car-size-comparator/PROMPT.md](../../examples/car-size-comparator/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/car-size-comparator/](../../examples/car-size-comparator/)

- Overlays 2024 VW Golf Mk8, 2024 Toyota RAV4 Hybrid, and 2024 Tesla Model Y to a single true scale
- Checks length margin, mirror-to-door-frame clearance, and interior driver-door space against my-garage.txt
- Verdict: VW Golf PASS (621 mm door space), RAV4 TIGHT (fold mirrors, 555 mm door space), Tesla Model Y FAIL (489 mm < 550 mm target)

## Use it on your own data

Replace cars.json with the exact models you are comparing (or ask Antigravity to look up official manufacturer dimensions for your 2 to 3 models and cite the source), and put your real tape-measured garage numbers in my-garage.txt.
