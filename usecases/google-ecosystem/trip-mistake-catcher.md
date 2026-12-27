# Trip Mistake Catcher

Before you fly, Antigravity cross-checks every flight, hotel, museum ticket, train confirmation, and saved map list in one folder. It catches the subtle mistakes that ruin Day 1 (landing after hotel check-in closes, booking a museum on its closed weekday, or walking to the wrong train station) and builds a calm, offline, neighborhood-grouped itinerary.

![Lisbon Trip Check preview catching 3 clashes](../../assets/trip-mistake-catcher.png)

*Generated directly from bookings/*.txt and saved-places.csv in the sample folder.*

## Why it is worth running

Travel confirmations live in separate emails with different time zones and fine print. Checking real calendar weekdays and local times across all files at once takes seconds and saves hours of airport stress.

## Copy-paste prompt

Open the `examples/trip-mistake-catcher` folder as your workspace in Google Antigravity, then paste the prompt below. To use your own files, open your own folder and edit the Input line (and any line marked Sample).

Also saved standalone in [examples/trip-mistake-catcher/PROMPT.md](../../examples/trip-mistake-catcher/PROMPT.md).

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

## Try it on the sample

Sample folder: [examples/trip-mistake-catcher/](../../examples/trip-mistake-catcher/)

- Catches 3 clashes: CA 284 lands 23:40 after 22:00 check-in cutoff; National Tile Museum ticket is on Monday (closed Mondays); Porto train leaves Lisboa-Oriente, not Santa Apolonia
- Builds a 4-day phone-friendly offline plan (Fri May 15 to Mon May 18) with MAAT as Monday backup
- Leaves all booking files untouched and sends zero emails

## Use it on your own data

Save your own booking confirmation emails as .txt or .pdf files inside a bookings/ folder and export your saved places list as saved-places.csv. The prompt derives dates, cities, and weekdays automatically from your files.
