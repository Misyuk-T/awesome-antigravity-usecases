# Copy-paste prompt (trip-mistake-catcher)

Open the `examples/trip-mistake-catcher` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

```text
Goal: Catch timing, weekday, and location mistakes across my travel bookings, then build a relaxed offline day-by-day itinerary.
Input: Every .txt and .pdf file in ./bookings/ and ./saved-places.csv in this folder. Ignore README.md and PROMPT.md. Do not modify any input file.
Output: ./output/itinerary.html (single phone-friendly offline HTML file with inline CSS, no external assets).

Rules:
- Before planning any days, compare arrival times against check-in hours, ticket dates against venue opening days, and departure stations or airports against my travel notes.
- Derive all trip dates, cities, and real calendar weekdays directly from the booking files. Keep every time in the local time zone stated in the booking.
- For each clash, quote the conflicting details, name the source files, and give one concrete next step.
- Put all clashes at the top of the page. Below them, plan each full day between arrival and departure, grouping saved places by neighborhood.
- Never schedule a venue on a day it is closed; suggest an open backup from saved-places.csv. If a needed detail is missing, write "check before you go".
- Never modify reservations, send emails, or contact anyone automatically.

Check:
Print every clash found with its source filenames, the exact dates planned, confirm that zero venues are scheduled on a closed day, and list any file skipped or unreadable.
```
