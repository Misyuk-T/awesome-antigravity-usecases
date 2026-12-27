# Sample files for Car Size and Garage Fit Comparator

Ready-to-run sample inputs for the [Car Size and Garage Fit Comparator](../../usecases/personal-life/car-size-comparator.md) recipe.

## Copy-paste prompt

Grab the ready-to-paste prompt in [PROMPT.md](PROMPT.md).

## Included sample files

- `cars.json`
- `my-garage.txt`

## Expected result

- Overlays 2024 VW Golf Mk8, 2024 Toyota RAV4 Hybrid, and 2024 Tesla Model Y to a single true scale
- Checks length margin, mirror-to-door-frame clearance, and interior driver-door space against my-garage.txt
- Verdict: VW Golf PASS (621 mm door space), RAV4 TIGHT (fold mirrors, 555 mm door space), Tesla Model Y FAIL (489 mm < 550 mm target)
